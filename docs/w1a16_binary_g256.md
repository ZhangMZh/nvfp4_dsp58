# `W1A16_BINARY_G256` (`w1a16_binary_g256`)

Dedicated Versal DSP58 `TWO24` SIMD matrix-vector group engine for 1-bit symmetric binary weights (`w in {-1, +1}`, `G256` BF16 weight scales) multiplied by 16-bit BFP-16 activations (`G256` shared exponent), aligned with Humming symmetric binary quantization.

## Precision Metadata

| Property | Value |
| --- | --- |
| `-DPRECISION` / Macro | `W1A16_BINARY_G256` / `DSP58_PRECISION_W1A16_BINARY_G256` (`ID = 116256`) |
| Slug | `w1a16_binary_g256` |
| Weights / Activations | Symmetric binary `{-1, +1}` (1-bit) / BF16 -> BFP-16 (16-bit) |
| Weight / Activation Scale Group | `256` (external BF16) / `256` (external BFP-16 `E_g`) |
| Compute Group | `256` elements (8 packets x 32 stripes x 16 rows) |
| Inline RTL Scaling | No (`DSP58_INLINE_BLOCK_SCALING = 0`) |

## Datapath Architecture

- **1-bit binary weight encoding:** Symmetric binary weights store offset-binary `uint1` `q in {0, 1}` with `w = 2*q - 1 in {-1, +1}`, packed on the wire as `code = q ^ 1` (`1'b0 -> +1`, `1'b1 -> -1`, satisfying `w = 1 - 2*code`). Because binary weights have no zero code, pipeline bubbles (`in_valid = 0`) zero both `preAct` and `preW` at stage 0.
- **Shared `S+ / S-` 2-stripe pairing (`8 MAC/DSP/cycle`):**
  - The 32 activation stripes are grouped into 16 pairs `(X_{2p}, X_{2p+1})`, precomputing `S+ = X0 + X1` (17-bit) and `S-[16:1] = (X0 - X1)[16:1]` (`S-[0] === S+[0]`) once in CLB adders (`use_dsp="no"`) and sharing them across all 16 rows.
  - Raw `(c0, c1)` weight pairs are registered directly at stage 2 (`0` stage-1 XOR LUTs). Each `(row, pair)` packs bits `(0, 1)` into a single 5-input `LUT6_2` (`BinaryLsbPairInitHex = "33F00FCC55AA55AA"` exploiting `S-[0] === S+[0]`) and computes bits `2..16` as `Y17[b] = ((c0 ^ c1) ? S-[b] : S+[b]) ^ c0` in a single 4-input LUT level (zero carry chains on DSP inputs). Because `|S±| <= 65534`, `w0*X0 + w1*X1 = sign_ext24(Y17) + c0` is exact directly from `Y17[16]`.
  - Per-row 8-step `c0` popcount accumulators (7-bit partial `acc` + single 8-bit group-end holding register `doneAcc` feeding the exit adder directly) inject the two's-complement `+1` corrections.
- **64 multiplier-free `DSP58 TWO24` SIMD slices:** 8 row-pairs x 2 sub-chains x length-4 `PCOUT -> PCIN` cascades (`DSP_MODE="INT24"`, `USE_SIMD="TWO24"`, `USE_MULT="NONE"`). Each accepted cycle computes `16 x 32 = 512` MACs (`II=1`); every 8 accepted packets accumulate one exact 256-element group (`group II=8`, max `256 * 32767 = 8,388,352 <= 2^23 - 1`, exact signed 24-bit). All delay lines use explicit `FDRE` registers (`shreg_extract="no"`, `0` SRL LUTs).
- **`INTERNAL_CREG` hold-repair option:** Checked-in RTL defaults to `fabricC = true` (`CREG = 0` with a 34-bit resettable `dont_touch` fabric C register sign-extended by wire to 48 bits) so standalone OOC builds close `0.1 ns` hold uncertainty at `WHS = 0.000 ns` with identical 9-cycle latency. Configure `-DINTERNAL_CREG=ON` before running `rtl-gen` (or pass `--internal-creg` to `dsp58.Generate`) to emit the `CREG = 1` variant.

## Interfaces and Bit Packing

| Module / Function | Reset | Role | Unstalled Latency |
| --- | --- | --- | ---: |
| `w1a16_binary_g256_core` | `rst` (active-high) | Core datapath (`ce`, `in_valid`/`out_valid`) | `9` clocks (pkt `II=1`, grp `II=8`) |
| `w1a16_binary_g256_axis` | `ap_rst` (active-high) | Dual-input RTL AXI4-Stream wrapper | `9` clocks (pkt `II=1`, grp `II=8`) |
| `w1a16_binary_g256_rtl` | `ap_rst` (active-high) | Dual-FIFO wrapper for Vitis HLS RTL blackbox | `9` clocks (pkt `II=1`, grp `II=8`) |
| `w1a16_binary_g256_fixture` | `ap_rst` (active-high) | Integration testbench with `axis_fifo2` boundaries | `11` clocks (pkt `II=1`, grp `II=8`) |
| `w1a16_binary_g256_hls` | `ap_rst_n` (active-low) | HLS DATAFLOW AXI4-Stream top (`depth=2` FIFOs) | `13` clocks (pkt `II=1`, grp `II=8`) |

- **Activation stream (`512` bits, `s_axis_act` / `act`):** 32 signed 16-bit BFP-16 elements (`X_k` in `bits[16*k +: 16]`, `|X_k| <= 32767`).
- **Weight stream (`512` bits, `s_axis_weight` / `weight`):** 32 stripes x 16 rows of 1-bit binary sign codes (row `r` of stripe `k` in `bit[16*k + r]`, `0 -> +1`, `1 -> -1`).
- **Output stream (`384` bits, `m_axis` / `output`):** 16 exact signed 24-bit group partials `sum(w * X)` emitted once per 8 accepted packets (row `r` in `bits[24*r +: 24]`). External BF16 weight scale and BFP-16 `E_g` rescaling are provided in [bfp16_codec.hpp](../hls/include/dsp58/bfp16_codec.hpp).

## Routed Versal V80 Metrics

Target: `xcv80-lsva4737-2MHP-e-S`, Vivado/Vitis 2025.1, `4.0 ns` (250 MHz), `0.1 ns` OOC setup/hold uncertainty, `0` BRAM/URAM.

| Flow | DSP58 | Routed LUT | SRL LUT | FF | Setup Slack (ns) | Hold Slack (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rtl-impl/internal` (`w1a16_binary_g256_axis`) | 64 | 4,198 | 0 | 7,264 | `+0.798` | `0.000` |
| `rtl-impl/integration` (`w1a16_binary_g256_fixture`) | 64 | 4,920 | 0 | 10,098 | `+0.994` | `0.000` |
| `ip-check/rtl` (`w1a16_binary_g256_axis.zip`) | 64 | 4,197 | 0 | 7,264 | `+0.945` | `0.000` |
| `ip-check/hls` (`dsp58_org_hls_w1a16_binary_g256_hls_1_0.zip`) | 64 | 5,726 | 0 | 13,073 | `+0.569` | `0.000` |

## Source Layout

- SpinalHDL: [W1A16BinaryG256.scala](../rtl/spinal/src/w1a16_binary_g256/W1A16BinaryG256.scala)
- Generated RTL: `rtl/generated/w1a16_binary_g256/w1a16_binary_g256_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w1a16_binary_g256/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w1a16_binary_g256.hpp](../hls/include/dsp58/w1a16_binary_g256.hpp), `hls/src/w1a16_binary_g256/{model,top}.cpp`, `hls/tb/w1a16_binary_g256/test.cpp`, `hls/scripts/w1a16_binary_g256.json.in`
- Pure-Python oracle: `tests/w1a16_binary_g256/{reference,test_reference}.py`
