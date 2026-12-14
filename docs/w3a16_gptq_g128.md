# `W3A16_GPTQ_G128` (`w3a16_gptq_g128`)

Dedicated Versal DSP58 `INT24 ONE58` dual-row multiplier-cascade engine for 3-bit symmetric GPTQ weights (`w in {-4, -3, -2, -1, 0, +1, +2, +3}`, `G128` BF16 weight scales) multiplied by 16-bit BFP-16 activations (`G128` shared exponent), aligned with Humming symmetric INT3 quantization.

## Precision Metadata

| Property | Value |
| --- | --- |
| `-DPRECISION` / Macro | `W3A16_GPTQ_G128` / `DSP58_PRECISION_W3A16_GPTQ_G128` (`ID = 316128`) |
| Slug | `w3a16_gptq_g128` |
| Weights / Activations | Signed INT3 `{-4..+3}` (3-bit) / BF16 -> BFP-16 (16-bit) |
| Weight / Activation Scale Group | `128` (external BF16) / `128` (external BFP-16 `E_g`) |
| Compute Group | `128` elements (8 packets x 16 stripes x 8 rows) |
| Inline RTL Scaling | No (`DSP58_INLINE_BLOCK_SCALING = 0`) |

## Datapath Architecture

- **3-bit two's-complement weight encoding:** Symmetric 3-bit GPTQ stores offset-binary `uint3` `q in {0..7}` with `w = q - 4 in {-4..+3}`, packed as `code = q ^ 4` (`w = -4*b2 + 2*b1 + b0`).
- **Dual-row `27x24` multiplier packing (`64` `DSP58 INT24 ONE58` slices):** Rather than expanding `±3*X` in fabric LUTs, each DSP58 packs two rows `(w0, w1)` sharing activation `X_k` into the 27-bit signed `A` port:
  - `A[26:0] = w1 * 2^23 + w0` (`A[2:0] = w0`, `A[22:3] = {20{w0[2]}}`, `A[26:23] = sext4(w1) - w0[2]`), costing only 2 tiny 4-input LUTs per DSP58 with port `C` completely unused (`CREG = 0`).
  - `4 row-pairs x 4 sub-chains x length-4 PCOUT -> PCIN` cascades (`DSP_MODE="INT24"`, `USE_SIMD="ONE58"`, `USE_MULT="MULTIPLY"`, `AREG=BREG=PREG=OPMODEREG=1`, `MREG=0` to avoid intra-site `MREG -> PREG` `0.1 ns` OOC hold limits) preceded by clean `preAct`/`preW` input registers. Each accepted cycle computes `8 x 16 = 128` MACs (`II=1`); every 8 accepted packets accumulate one exact 128-element group (`group II=8`).
- **Exact signed 25-bit exit reduction:** Each sub-chain accumulates 32 elements (`|L0|, |L1| <= 32 * 4 * 32767 = 4,194,176 < 2^22`), fitting strictly inside signed 23-bit packed lanes of `P[57:0]` (`|P| < 2^45 << 2^57`). The exit tree unpacks `L0 = signed(P[22:0])` and `L1 = signed(P[46:23]) + P[22]` (cancelling two's-complement borrow) and sums all 4 sub-chains into exact signed 25-bit partials (`[-16,776,704, +16,776,704]`), with explicit `FDRE` delay lines (`shreg_extract="no"`, `0` SRL LUTs).

## Interfaces and Bit Packing

| Module / Function | Reset | Role | Unstalled Latency |
| --- | --- | --- | ---: |
| `w3a16_gptq_g128_core` | `rst` (active-high) | Core datapath (`ce`, `in_valid`/`out_valid`) | `9` clocks (pkt `II=1`, grp `II=8`) |
| `w3a16_gptq_g128_axis` | `ap_rst` (active-high) | Dual-input RTL AXI4-Stream wrapper | `9` clocks (pkt `II=1`, grp `II=8`) |
| `w3a16_gptq_g128_rtl` | `ap_rst` (active-high) | Dual-FIFO wrapper for Vitis HLS RTL blackbox | `9` clocks (pkt `II=1`, grp `II=8`) |
| `w3a16_gptq_g128_fixture` | `ap_rst` (active-high) | Integration testbench with `axis_fifo2` boundaries | `11` clocks (pkt `II=1`, grp `II=8`) |
| `w3a16_gptq_g128_hls` | `ap_rst_n` (active-low) | HLS DATAFLOW AXI4-Stream top (`depth=2` FIFOs) | `13` clocks (pkt `II=1`, grp `II=8`) |

- **Activation stream (`256` bits, `s_axis_act` / `act`):** 16 signed 16-bit BFP-16 elements (`X_k` in `bits[16*k +: 16]`, `|X_k| <= 32767`).
- **Weight stream (`384` bits, `s_axis_weight` / `weight`):** 16 stripes x 8 rows of 3-bit INT3 codes (row `r` of stripe `k` in `bits[3*(8*k + r) +: 3]`).
- **Output stream (`200` bits, `m_axis` / `output`):** 8 exact signed 25-bit group partials `sum(w * X)` tightly packed (row `r` in `bits[25*r +: 25]`), emitted once per 8 accepted packets. External BF16 weight scale and BFP-16 `E_g` rescaling are provided in [bfp16_codec.hpp](../hls/include/dsp58/bfp16_codec.hpp).

## Routed Versal V80 Metrics

Target: `xcv80-lsva4737-2MHP-e-S`, Vivado/Vitis 2025.1, `4.0 ns` (250 MHz), `0.1 ns` OOC setup/hold uncertainty, `0` BRAM/URAM.

| Flow | DSP58 | Routed LUT | SRL LUT | FF | Setup Slack (ns) | Hold Slack (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rtl-impl/internal` (`w3a16_gptq_g128_axis`) | 64 | 944 | 0 | 2,966 | `+1.147` | `0.000` |
| `rtl-impl/integration` (`w3a16_gptq_g128_fixture`) | 64 | 1,382 | 0 | 4,663 | `+0.649` | `0.000` |
| `ip-check/rtl` (`w3a16_gptq_g128_axis.zip`) | 64 | 944 | 0 | 2,966 | `+1.151` | `0.000` |
| `ip-check/hls` (`dsp58_org_hls_w3a16_gptq_g128_hls_1_0.zip`) | 64 | 1,845 | 0 | 6,418 | `+0.870` | `0.000` |

## Source Layout

- SpinalHDL: [W3A16GptqG128.scala](../rtl/spinal/src/w3a16_gptq_g128/W3A16GptqG128.scala)
- Generated RTL: `rtl/generated/w3a16_gptq_g128/w3a16_gptq_g128_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w3a16_gptq_g128/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w3a16_gptq_g128.hpp](../hls/include/dsp58/w3a16_gptq_g128.hpp), `hls/src/w3a16_gptq_g128/{model,top}.cpp`, `hls/tb/w3a16_gptq_g128/test.cpp`, `hls/scripts/w3a16_gptq_g128.json.in`
- Pure-Python oracle: `tests/w3a16_gptq_g128/{reference,test_reference}.py`
