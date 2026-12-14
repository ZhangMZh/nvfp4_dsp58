# `W2A16_GPTQ_G128` (`w2a16_gptq_g128`)

Dedicated Versal DSP58 `INT24 ONE58` Hybrid (`M + C`) matrix-vector group engine for 2-bit symmetric GPTQ weights (`w in {-2, -1, 0, +1}`, `G128` BF16 weight scales) multiplied by 16-bit BFP-16 activations (`G128` shared exponent).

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
- **Hybrid `INT24 ONE58` multiplier + post-adder (`M + C`) co-execution (`64` `DSP58` slices, `1,088` `LUT6_2`s):**
  - **Even stripes `kA` (hardware `27x24` multiplier `M`):** Packs two rows `(w0, w1)` into `A[26:0] = w1 * 2^24 + w0` (`top3 = sext3(w1) - w0[1]`, 3 inputs) multiplied by signed 16-bit `X_{kA}` on `B`, eliminating half of all fabric `LUT6_2` encoders (`-1,088` `LUT6_2`s) and half of all popcount inputs.
  - **Odd stripes `kC` (single-pass 5-input `LUT6_2` + port `C`):** `1,024` `Int2PairInitHex` data LUTs + `64` `Int2BiasedSignPairInitHex` sign LUTs encode `U0[16:0] = Y0 + 2^16 in [1, 131070]` (even row, MSB pre-inverted in LUT) and signed `Y1[16:0]` (odd row), feeding `W = C` with static `OPMODE = 0x185` (`j=0`) / `0x195` (`j>0`, `OPMODEREG=0`, `MREG=0`).
  - **Zero-borrow wire unpacking & single-bit bias cancellation:** Head slices (`j=0`) wire `+2^18` on `C_0[18]`, keeping every 4-DSP sub-chain lane-0 sum strictly positive (`[+12, +1,048,560]`, `P[23:21] === 3'b000`, zero borrow into bit 24). A 4-packet fabric group accumulator adds the 16-odd-stripe `code[1]` `doneB1` popcount and cancels the `16 * 2^19 = 2^23` group bias via `^ 24'h800000`. Each accepted cycle computes `8 x 32 = 256` MACs (`II=1`, `group II=4`). All delay lines use explicit `FDRE` registers (`shreg_extract="no"`, `0` SRL LUTs).
- **`INTERNAL_CREG` hold-repair option:** Checked-in RTL defaults to `fabricC = true` (`CREG = 0` with a 34-bit resettable `dont_touch` fabric C register) so standalone OOC builds close `0.1 ns` hold uncertainty at `WHS >= 0.000 ns` with identical 9-cycle latency. Configure `-DINTERNAL_CREG=ON` before running `rtl-gen` (or pass `--internal-creg` to `dsp58.Generate`) to emit the `CREG = 1` variant for full-chip `tapa-infer`/SLASH flows.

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
| `rtl-impl/internal` (`w2a16_gptq_g128_axis`) | 64 | 2,388 | 0 | 5,829 | `+0.965` | `0.000` |
| `rtl-impl/integration` (`w2a16_gptq_g128_fixture`) | 64 | 3,015 | 0 | 8,282 | `+0.895` | `+0.005` |
| `ip-check/rtl` (`w2a16_gptq_g128_axis.zip`) | 64 | 2,388 | 0 | 5,829 | `+0.960` | `0.000` |
| `ip-check/hls` (`dsp58_org_hls_w2a16_gptq_g128_hls_1_0.zip`) | 64 | 3,667 | 0 | 10,932 | `+0.637` | `+0.002` |

## Source Layout

- SpinalHDL: [W2A16GptqG128.scala](../rtl/spinal/src/w2a16_gptq_g128/W2A16GptqG128.scala)
- Generated RTL: `rtl/generated/w2a16_gptq_g128/w2a16_gptq_g128_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w2a16_gptq_g128/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w2a16_gptq_g128.hpp](../hls/include/dsp58/w2a16_gptq_g128.hpp), `hls/src/w2a16_gptq_g128/{model,top}.cpp`, `hls/tb/w2a16_gptq_g128/test.cpp`, `hls/scripts/w2a16_gptq_g128.json.in`
- Pure-Python oracle: `tests/w2a16_gptq_g128/{reference,test_reference}.py`
