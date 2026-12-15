# `W1A16_BINARY_G256` (`w1a16_binary_g256`)

Dedicated 8-row Versal DSP58 `TWO24` SIMD matrix-vector group engine with inline 512-bit multi-rate weight half-slicing for 1-bit symmetric binary weights (`w in {-1, +1}`, `G256` BF16 weight scales) multiplied by 16-bit BFP-16 activations (`G256` shared exponent), aligned with Humming symmetric binary quantization and the 8-row A16 datapath contract.

## Precision Metadata

| Property | Value |
| --- | --- |
| `-DPRECISION` / Macro | `W1A16_BINARY_G256` / `DSP58_PRECISION_W1A16_BINARY_G256` (`ID = 116256`) |
| Slug | `w1a16_binary_g256` |
| Weights / Activations | Symmetric binary `{-1, +1}` (1-bit) / BF16 -> BFP-16 (16-bit) |
| Weight / Activation Scale Group | `256` (external BF16) / `256` (external BFP-16 `E_g`) |
| Compute Group | `256` elements (8 steps x 32 stripes x 8 rows; `8 x 512b` act + `4 x 512b` weight beats) |
| Inline RTL Scaling | No (`DSP58_INLINE_BLOCK_SCALING = 0`) |

## Datapath Architecture

- **1-bit binary weight encoding:** Symmetric binary weights store offset-binary `uint1` `q in {0, 1}` with `w = 2*q - 1 in {-1, +1}`, packed on the wire as `code = q ^ 1` (`1'b0 -> +1`, `1'b1 -> -1`, satisfying `w = 1 - 2*code`). Because binary weights have no zero code, pipeline bubbles (`stepFire = 0`) zero both `preAct` and `preW` at stage 0.
- **Stage-0 multi-rate `512b -> 256b` weight half-slicing:** Over each 8-step `G256` group (`group II = 8`):
  - `in_act[511:0]` is consumed every step (`8` beats/group, 32 signed 16-bit elements/step).
  - `in_weight[511:0]` is consumed on even steps (`step[0] == 0`, `4` beats/group), feeding `in_weight[255:0]` immediately on even steps and buffering `in_weight[511:256]` in `wtHold` (`256` FF) for odd steps (`step[0] == 1`), eliminating external HLS weight half-slicing and dual-row finalization muxes.
- **Shared `S+ / S-` 2-stripe pairing (`8 MAC/DSP/cycle`):**
  - The 32 activation stripes are grouped into 16 pairs `(X_{2p}, X_{2p+1})`, precomputing `S+ = X0 + X1` (17-bit) and `S-[16:1] = (X0 - X1)[16:1]` (`S-[0] === S+[0]`) once in CLB adders (`use_dsp="no"`) and sharing them across all 8 rows.
  - Raw `(c0, c1)` weight pairs are registered directly at stage 2 (`0` stage-1 XOR LUTs). Each `(row, pair)` packs bits `(0, 1)` into a single 5-input `LUT6_2` (`BinaryLsbPairInitHex = "33F00FCC55AA55AA"` exploiting `S-[0] === S+[0]`) and computes bits `2..16` as `Y17[b] = ((c0 ^ c1) ? S-[b] : S+[b]) ^ c0` in a single 4-input LUT level (zero carry chains on DSP inputs). Because `|S±| <= 65534`, `w0*X0 + w1*X1 = sign_ext24(Y17) + c0` is exact directly from `Y17[16]`.
  - Per-row 8-step `c0` popcount accumulators (7-bit partial `acc` + single 8-bit group-end holding register `doneAcc` feeding the exit adder directly) inject the two's-complement `+1` corrections.
- **32 static-`OPMODE` multiplier-free `DSP58 TWO24` SIMD slices:** `4 row-pairs x 4 sub-chains x length-2 PCOUT -> PCIN` cascades (`DSP_MODE="INT24"`, `USE_SIMD="TWO24"`, `USE_MULT="NONE"`, `OPMODEREG=0` with constant `9'b000110011` on `idx = 0` and `9'b000010011` on `idx = 1`). Each accepted step computes `8 x 32 = 256` MACs; every 8 steps accumulate one exact 256-element group (`group II = 8`, max `256 * 32767 = 8,388,352 <= 2^23 - 1`, exact signed 24-bit). All delay lines use explicit `FDRE` registers (`shreg_extract="no"`, `0` SRL LUTs).
- **`INTERNAL_CREG` hold-repair option:** Checked-in RTL defaults to `fabricC = true` (`CREG = 0` with a 34-bit resettable `dont_touch` fabric C register sign-extended by wire to 48 bits) so standalone OOC builds close `0.1 ns` hold uncertainty cleanly with identical 9-cycle latency. Configure `-DINTERNAL_CREG=ON` before running `rtl-gen` (or pass `--internal-creg` to `dsp58.Generate`) to emit the `CREG = 1` variant (saving `1,088` fabric FFs).

## Interfaces and Bit Packing

| Module / Function | Reset | Role | Unstalled Latency |
| --- | --- | --- | ---: |
| `w1a16_binary_g256_core` | `rst` (active-high) | Multi-rate core (`ce`, `in_act_*`, `in_weight_*`) | `9` clocks (8 act + 4 wt, grp `II=8`) |
| `w1a16_binary_g256_axis` | `ap_rst` (active-high) | Dual-512b RTL AXI4-Stream wrapper | `9` clocks (8 act + 4 wt, grp `II=8`) |
| `w1a16_binary_g256_rtl` | `ap_rst` (active-high) | Dual-512b FIFO wrapper for Vitis HLS blackbox | `9` clocks (8 act + 4 wt, grp `II=8`) |
| `w1a16_binary_g256_fixture` | `ap_rst` (active-high) | Integration testbench with `axis_fifo2` boundaries | `11` clocks (8 act + 4 wt, grp `II=8`) |
| `w1a16_binary_g256_hls` | `ap_rst_n` (active-low) | HLS DATAFLOW AXI4-Stream top (`depth=2` FIFOs) | `13` clocks (8 act + 4 wt, grp `II=8`) |

- **Activation stream (`512` bits, `s_axis_act` / `act`, `8` beats/group):** 32 signed 16-bit BFP-16 elements per step (`X_k` in `bits[16*k +: 16]`, `|X_k| <= 32767`), consumed every step (`II = 1`).
- **Weight stream (`512` bits, `s_axis_weight` / `weight`, `4` beats/group):** `{odd_step_256b, even_step_256b}` per 512-bit word (`32 stripes x 8 rows` of 1-bit binary sign codes per 256-bit half-word, row `r` of stripe `k` in `bit[8*k + r]`, `0 -> +1`, `1 -> -1`), consumed on steps `0, 2, 4, 6`.
- **Output stream (`192` bits, `m_axis` / `output`, `1` beat/group):** 8 exact signed 24-bit group partials `sum(w * X)` emitted once per 8 steps (row `r` in `bits[24*r +: 24]`). External BF16 weight scale and BFP-16 `E_g` rescaling are provided in [bfp16_codec.hpp](../hls/include/dsp58/bfp16_codec.hpp).

## Routed Versal V80 Metrics

Target: `xcv80-lsva4737-2MHP-e-S`, Vivado/Vitis 2025.1, `4.0 ns` (250 MHz), `0.1 ns` OOC setup/hold uncertainty, `0` BRAM/URAM.

| Flow | DSP58 | Routed LUT | SRL LUT | FF | Setup Slack (ns) | Hold Slack (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rtl-impl/internal` (`w1a16_binary_g256_axis`) | 32 | 2,738 | 0 | 4,374 | `+1.130` | `+0.008` |
| `rtl-impl/integration` (`w1a16_binary_g256_fixture`) | 32 | 3,360 | 0 | 6,820 | `+1.277` | `+0.011` |
| `ip-check/rtl` (`w1a16_binary_g256_axis.zip`) | 32 | 2,738 | 0 | 4,374 | `+1.130` | `+0.008` |
| `ip-check/hls` (`dsp58_org_hls_w1a16_binary_g256_hls_1_0.zip`) | 32 | 4,045 | 0 | 9,326 | `+1.103` | `+0.008` |

## Source Layout

- SpinalHDL: [W1A16BinaryG256.scala](../rtl/spinal/src/w1a16_binary_g256/W1A16BinaryG256.scala)
- Generated RTL: `rtl/generated/w1a16_binary_g256/w1a16_binary_g256_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w1a16_binary_g256/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w1a16_binary_g256.hpp](../hls/include/dsp58/w1a16_binary_g256.hpp), `hls/src/w1a16_binary_g256/{model,top}.cpp`, `hls/tb/w1a16_binary_g256/test.cpp`, `hls/scripts/w1a16_binary_g256.json.in`
- Pure-Python oracle: `tests/w1a16_binary_g256/{reference,test_reference}.py`
