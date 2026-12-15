# `W3A16_GPTQ_G128` (`w3a16_gptq_g128`)

Dedicated Versal DSP58 `INT24 ONE58` Hybrid `M + C` dual-row engine with inline 512-bit multi-rate unpacking for 3-bit symmetric GPTQ weights (`w in {-4, -3, -2, -1, 0, +1, +2, +3}`, `G128` BF16 weight scales) multiplied by 16-bit BFP-16 activations (`G128` shared exponent), aligned with Humming symmetric INT3 quantization.

## Precision Metadata

| Property | Value |
| --- | --- |
| `-DPRECISION` / Macro | `W3A16_GPTQ_G128` / `DSP58_PRECISION_W3A16_GPTQ_G128` (`ID = 316128`) |
| Slug | `w3a16_gptq_g128` |
| Weights / Activations | Signed INT3 `{-4..+3}` (3-bit) / BF16 -> BFP-16 (16-bit) |
| Weight / Activation Scale Group | `128` (external BF16) / `128` (external BFP-16 `E_g`) |
| Compute Group | `128` elements (8 steps x 16 stripes x 8 rows; `4 x 512b` act + `6 x 512b` weight beats) |
| Inline RTL Scaling | No (`DSP58_INLINE_BLOCK_SCALING = 0`) |

## Datapath Architecture

- **3-bit two's-complement weight encoding:** Symmetric 3-bit GPTQ stores offset-binary `uint3` `q in {0..7}` with `w = q - 4 in {-4..+3}`, packed as `code = q ^ 4` (`w = -4*b2 + 2*b1 + b0`).
- **Stage-0 multi-rate `512b` unpacking:** Eliminates external HLS gearbox/slicer logic and consumes dense 512-bit HBM/BRAM streams directly over an 8-step group (`group II = 8`):
  - `in_act[511:0]` is popped on even steps (`step[0] == 0`, `4` beats/group), feeding `in_act[255:0]` immediately and buffering `in_act[511:256]` in `actHold` (`256` FF) for `step[0] == 1`.
  - `in_weight[511:0]` is popped on `step[1:0] != 3` (`6` beats/group = `3,072` bits = two `1,536`-bit half-groups) via a 128-bit-aligned 4-phase `3:4` gearbox (`wtHold`, `384` FF) that emits one `384`-bit (`16 stripes x 8 rows x 3b`) slice every step.
- **32-DSP Hybrid `M + C` dual-row engine (`4 MAC/DSP/cycle`):** Pairs the 16 stripes into 8 stripe-pairs `(X_{2s}, X_{2s+1})` across `4 row-pairs x 4 sub-chains x length-2 PCOUT -> PCIN` cascades (`32` `DSP58 INT24 ONE58` slices, `-50%` DSP58 vs 64-DSP pure-`M`):
  - **Even stripe `2*s` on port `C`:** Precomputes `3 * X_{2s}` (18-bit) once per even stripe in 8 shared CLB adders (`use_dsp="no"`). Each row selects `w * X_{2s} = sign_ext(Y19) + neg` using one `LUT6_2` (`Int3LsbPairInitHex = "55FFAA0078787878"`) for bits `(0, 1)` and 4-input mux-XOR LUTs for bits `2..18`, packing `(row 2*rp, row 2*rp+1)` with `+2^21` lane-0 bias into `C[41:0]` on the sub-chain entry DSP (`C = 0` on `idx = 1` with `neg_{2s}` routed into `A`).
  - **Odd stripe `2*s+1` on multiplier `A * B`:** Packs `(w_0 + neg_{2s,0} + neg_{2s,2}) + (w_1 + neg_{2s,1} + neg_{2s,3}) * 2^22` into `A[33:0]` multiplied by `B[23:0] = sext24(X_{2s+1})` (`AREG=BREG=PREG=OPMODEREG=1`, `MREG=0`).
- **Exact signed 25-bit exit reduction:** Each length-2 sub-chain accumulates 4 stripe-pairs (`32` elements/group per sub-chain), keeping lane-0 strictly non-negative (`[2^21 - 1,048,544, 2^21 + 1,048,544] subset [0, 2^22 - 1]`) with zero inter-lane borrow (`L0 = P[21:0]`, `L1 = signed(P[44:22])`). Summing the 4 sub-chains accumulates `+8 * 2^21 = +2^24` on even rows, cancelled in zero LUTs by toggling bit 24 (`^ 25'h1000000`) when latching `outReg` (`[-16,776,704, +16,776,704]`). All delay lines use explicit `FDRE` registers (`shreg_extract="no"`, `0` SRL LUTs).
- **`INTERNAL_CREG` option:** Checked-in RTL defaults to `fabricC = true` (`CREG = 0` with 42-bit resettable `dont_touch` fabric C registers on the 16 entry DSPs) to close `0.1 ns` OOC hold uncertainty cleanly. Passing `-DINTERNAL_CREG=ON` before `rtl-gen` switches entry slices to `CREG = 1` (saving `672` fabric FFs).

## Interfaces and Bit Packing

| Module / Function | Reset | Role | Unstalled Latency |
| --- | --- | --- | ---: |
| `w3a16_gptq_g128_core` | `rst` (active-high) | Multi-rate core (`ce`, `in_act_*`, `in_weight_*`) | `9` clocks (4 act + 6 wt, grp `II=8`) |
| `w3a16_gptq_g128_axis` | `ap_rst` (active-high) | Dual-512b RTL AXI4-Stream wrapper | `9` clocks (4 act + 6 wt, grp `II=8`) |
| `w3a16_gptq_g128_rtl` | `ap_rst` (active-high) | Dual-512b FIFO wrapper for Vitis HLS blackbox | `9` clocks (4 act + 6 wt, grp `II=8`) |
| `w3a16_gptq_g128_fixture` | `ap_rst` (active-high) | Integration testbench with `axis_fifo2` boundaries | `11` clocks (4 act + 6 wt, grp `II=8`) |
| `w3a16_gptq_g128_hls` | `ap_rst_n` (active-low) | HLS DATAFLOW AXI4-Stream top (`depth=2` FIFOs) | `13` clocks (4 act + 6 wt, grp `II=8`) |

- **Activation stream (`512` bits, `s_axis_act` / `act`, `4` beats/group):** 32 signed 16-bit BFP-16 elements per word (`{odd_step_256b, even_step_256b}`, `|X_k| <= 32767`), consumed on steps `0, 2, 4, 6`.
- **Weight stream (`512` bits, `s_axis_weight` / `weight`, `6` beats/group):** Two concatenated `1,536`-bit half-groups (`3 x 512b` words per 4-step half-group, each carrying four `384`-bit `16 stripes x 8 rows x 3b` slices), consumed on steps `0, 1, 2, 4, 5, 6`.
- **Output stream (`200` bits, `m_axis` / `output`, `1` beat/group):** 8 exact signed 25-bit group partials `sum(w * X)` tightly packed (row `r` in `bits[25*r +: 25]`). External BF16 weight scale and BFP-16 `E_g` rescaling are provided in [bfp16_codec.hpp](../hls/include/dsp58/bfp16_codec.hpp).

## Routed Versal V80 Metrics

Target: `xcv80-lsva4737-2MHP-e-S`, Vivado/Vitis 2025.1, `4.0 ns` (250 MHz), `0.1 ns` OOC setup/hold uncertainty, `0` BRAM/URAM.

| Flow | DSP58 | Routed LUT | SRL LUT | FF | Setup Slack (ns) | Hold Slack (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rtl-impl/internal` (`w3a16_gptq_g128_axis`) | 32 | 4,233 | 0 | 3,871 | `+1.129` | `+0.005` |
| `rtl-impl/integration` (`w3a16_gptq_g128_fixture`) | 32 | 4,854 | 0 | 6,336 | `+0.944` | `+0.004` |
| `ip-check/rtl` (`w3a16_gptq_g128_axis.zip`) | 32 | 4,233 | 0 | 3,871 | `+1.129` | `+0.005` |
| `ip-check/hls` (`dsp58_org_hls_w3a16_gptq_g128_hls_1_0.zip`) | 32 | 5,128 | 0 | 7,233 | `+1.100` | `+0.006` |

## Source Layout

- SpinalHDL: [W3A16GptqG128.scala](../rtl/spinal/src/w3a16_gptq_g128/W3A16GptqG128.scala)
- Generated RTL: `rtl/generated/w3a16_gptq_g128/w3a16_gptq_g128_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w3a16_gptq_g128/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w3a16_gptq_g128.hpp](../hls/include/dsp58/w3a16_gptq_g128.hpp), `hls/src/w3a16_gptq_g128/{model,top}.cpp`, `hls/tb/w3a16_gptq_g128/test.cpp`, `hls/scripts/w3a16_gptq_g128.json.in`
- Pure-Python oracle: `tests/w3a16_gptq_g128/{reference,test_reference}.py`
