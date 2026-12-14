# `W2A16_GPTQ_G128` (`w2a16_gptq_g128`)

Dedicated Versal DSP58 `TWO24` SIMD matrix-vector group engine for 2-bit symmetric GPTQ weights (`w in {-2, -1, 0, +1}`, `G128` BF16 weight scales) multiplied by 16-bit BFP-16 activations (`G128` shared exponent), ported from `tapa-infer`'s routing-lean `a16_f1_l4_lean` architecture.

## Precision Metadata

| Property | Value |
| --- | --- |
| `-DPRECISION` / Macro | `W2A16_GPTQ_G128` / `DSP58_PRECISION_W2A16_GPTQ_G128` (`ID = 216128`) |
| Slug | `w2a16_gptq_g128` |
| Weights / Activations | Signed INT2 `{-2, -1, 0, +1}` (2-bit) / BF16 -> BFP-16 (16-bit) |
| Weight / Activation Scale Group | `128` (external BF16) / `128` (external BFP-16 `E_g`) |
| Compute Group | `128` elements (4 packets x 32 stripes x 8 rows) |
| Inline RTL Scaling | No (`DSP58_INLINE_BLOCK_SCALING = 0`) |

## Datapath Architecture

- **2-bit two's-complement weight encoding:** Symmetric 2-bit GPTQ stores offset-binary `uint2` `q in {0, 1, 2, 3}` with `w = q - 2 in {-2, -1, 0, +1}`, packed as `code = q ^ 2` (`2'b00 -> 0`, `2'b01 -> +1`, `2'b10 -> -2`, `2'b11 -> -1`), satisfying `w = -2*b1 + b0`.
- **Single-pass 5-input `LUT6_2` encoding (`2,176` primitives):** Uses `w * X = sign_ext24(Y(code, X)) + code[1]` packed two bits per Versal `LUT6_2`:
  - `2,048` 5-input `Int2PairInitHex` data LUTs (`I0 = X[2b-1]` shift input for `-2*X`, `I1 = X[2b]`, `I2 = X[2b+1]`, `I3 = code[0]`, `I4 = code[1]`).
  - `128` `Int2SignPairInitHex` sign-extension LUTs producing the 17th signed bit needed when `code = 2'b10` (`-2*X`).
  - Per-row 4-step `code[1]` popcount accumulators inject the two's-complement `+1` corrections at the cascade exit.
- **64 multiplier-free `DSP58 TWO24` SIMD slices:** 4 row-pairs x 4 sub-chains x length-4 `PCOUT -> PCIN` cascades (`DSP_MODE="INT24"`, `USE_SIMD="TWO24"`, `USE_MULT="NONE"`). Each accepted cycle computes `8 x 32 = 256` MACs (`II=1`); every 4 accepted packets accumulate one exact 128-element group (`group II=4`). All delay lines use explicit `FDRE` registers (`shreg_extract="no"`, `0` SRL LUTs).
- **`INTERNAL_CREG` hold-repair option:** Checked-in RTL defaults to `fabricC = true` (`CREG = 0` with a resettable `dont_touch` fabric C register) so standalone OOC builds close `0.1 ns` hold uncertainty at `WHS = 0.000 ns` with identical 9-cycle latency. Configure `-DINTERNAL_CREG=ON` before running `rtl-gen` (or pass `--internal-creg` to `dsp58.Generate`) to emit the `CREG = 1` variant for full-chip `tapa-infer`/SLASH flows.

## Interfaces and Bit Packing

| Module / Function | Reset | Role | Unstalled Latency |
| --- | --- | --- | ---: |
| `w2a16_gptq_g128_core` | `rst` (active-high) | Core datapath (`ce`, `in_valid`/`out_valid`) | `9` clocks (pkt `II=1`, grp `II=4`) |
| `w2a16_gptq_g128_axis` | `ap_rst` (active-high) | Dual-input RTL AXI4-Stream wrapper | `9` clocks (pkt `II=1`, grp `II=4`) |
| `w2a16_gptq_g128_rtl` | `ap_rst` (active-high) | Dual-FIFO wrapper for Vitis HLS RTL blackbox | `9` clocks (pkt `II=1`, grp `II=4`) |
| `w2a16_gptq_g128_fixture` | `ap_rst` (active-high) | Integration testbench with `axis_fifo2` boundaries | `11` clocks (pkt `II=1`, grp `II=4`) |
| `w2a16_gptq_g128_hls` | `ap_rst_n` (active-low) | HLS DATAFLOW AXI4-Stream top (`depth=2` FIFOs) | `13` clocks (pkt `II=1`, grp `II=4`) |

- **Activation stream (`512` bits, `s_axis_act` / `act`):** 32 signed 16-bit BFP-16 elements (`X_k` in `bits[16*k +: 16]`, `|X_k| <= 32767`).
- **Weight stream (`512` bits, `s_axis_weight` / `weight`):** 32 stripes x 8 rows of 2-bit INT2 codes (row `r` of stripe `k` in `bits[2*(8*k + r) +: 2]`).
- **Output stream (`192` bits, `m_axis` / `output`):** 8 exact signed 24-bit group partials `sum(w * X)` emitted once per 4 accepted packets (row `r` in `bits[24*r +: 24]`). External BF16 weight scale and BFP-16 `E_g` rescaling are provided in [bfp16_codec.hpp](../hls/include/dsp58/bfp16_codec.hpp).

## Routed Versal V80 Metrics

Target: `xcv80-lsva4737-2MHP-e-S`, Vivado/Vitis 2025.1, `4.0 ns` (250 MHz), `0.1 ns` OOC setup/hold uncertainty, `0` BRAM/URAM.

| Flow | DSP58 | Routed LUT | SRL LUT | FF | Setup Slack (ns) | Hold Slack (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rtl-impl/internal` (`w2a16_gptq_g128_axis`) | 64 | 3,445 | 0 | 7,365 | `+0.508` | `0.000` |
| `rtl-impl/integration` (`w2a16_gptq_g128_fixture`) | 64 | 4,073 | 0 | 9,818 | `+0.890` | `0.000` |
| `ip-check/rtl` (`w2a16_gptq_g128_axis.zip`) | 64 | 3,445 | 0 | 7,365 | `+0.527` | `0.000` |
| `ip-check/hls` (`dsp58_org_hls_w2a16_gptq_g128_hls_1_0.zip`) | 64 | 4,683 | 0 | 12,471 | `+0.588` | `0.000` |

## Source Layout

- SpinalHDL: [W2A16GptqG128.scala](../rtl/spinal/src/w2a16_gptq_g128/W2A16GptqG128.scala)
- Generated RTL: `rtl/generated/w2a16_gptq_g128/w2a16_gptq_g128_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w2a16_gptq_g128/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w2a16_gptq_g128.hpp](../hls/include/dsp58/w2a16_gptq_g128.hpp), `hls/src/w2a16_gptq_g128/{model,top}.cpp`, `hls/tb/w2a16_gptq_g128/test.cpp`, `hls/scripts/w2a16_gptq_g128.json.in`
- Pure-Python oracle: `tests/w2a16_gptq_g128/{reference,test_reference}.py`
