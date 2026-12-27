# `W2A16_GPTQ_G128` (`w2a16_gptq_g128`)

Dedicated Versal DSP58 multiplier-free `INT24 ONE58` 3-row (`19 + 19 + 20`) matrix-vector group engine for 2-bit symmetric GPTQ weights (`w in {-2, -1, 0, +1}`, `G128` BF16 weight scales) multiplied by 16-bit BFP-16 activations (`G128` shared exponent).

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
- **Multiplier-free `INT24 ONE58` (`USE_MULT="NONE"`) 3-row `19 + 19 + 20 = 58b` packing (`48` `DSP58` slices, `-25%` DSP58 vs 64-DSP Hybrid `M+C`, `0` frontend carry chains):**
  - **Row-group & cascade topology:** Partitions the 8 output rows into 3 row-groups `(0, 1, 2)`, `(3, 4, 5)`, and `(6, 7, 0)` across `8` sub-chains (`c = 0..7`) x `chainLen = 2` (`j = 0..1`) = `48` static-`OPMODE` `DSP58` 58-bit 3-input adders (`P = PCIN + A:B + C`, `OPMODEREG = 0`, `9'h00F` on `j = 0` and `9'h01F` on `j = 1`). Each slice consumes even stripe `kAB = 16*j + 2*c` on `{A[33:0], B[23:0]}` and odd stripe `kC = kAB + 1` on `C[57:0]`.
  - **Single-LUT-level zero-crosstalk encoding (`2,176` `LUT6_2` sites):** Per stripe, `64` `Int2PairInitHex` data `LUT6_2`s, `3` `Int2DualBiasedSignPairInitHex` (`"AAAA55FFA7A7A7A7"`) dual-biased sign `LUT6_2`s, and `1` `Int2SignPairInitHex` top-slot sign `LUT6_2` encode `+2^16`-biased unsigned `U[16:0] = Y + 2^16 in [+1, +131070]` into low 19-bit slots `[18:0]` and `[37:19]` plus signed `sext20(Y[16:0])` into top 20-bit slot `[57:38]` (`20'd0` on group 2). Summing 4 terms over `chainLen = 2` keeps both low slots strictly inside `[+4, +524280] subset [1, 2^19 - 1]`, guaranteeing zero borrow and zero carry into bit `19` or bit `38` with no head wire bias.
  - **3-stage fabric reduction & single-bit bias cancellation:** An `8 -> 4 -> 2 -> 1` fabric reduction tree (`use_dsp="no"`) plus 4-packet group accumulator adds the 32-stripe `code[1]` `doneB1` popcount (`0..128`) on the group-last beat and cancels the `128 * 2^16 = 2^23` group bias on biased rows (`0, 1, 3, 4, 6, 7`) via `^ 24'h800000` (unbiased top-slot rows `2, 5` latch directly). Each accepted cycle computes `8 x 32 = 256` MACs (`II=1`, `group II=4`). All delay lines use explicit `FDRE` registers (`shreg_extract="no"`, `0` SRL LUTs).
- **`INTERNAL_CREG` hold-repair option:** Checked-in RTL defaults to `fabricC = true` (`CREG = 0` with `51`-bit / `34`-bit resettable `dont_touch` fabric C registers) so standalone OOC builds close `0.1 ns` hold uncertainty at `WHS >= 0.000 ns` with identical 9-cycle latency. Configure `-DINTERNAL_CREG=ON` before running `rtl-gen` (or pass `--internal-creg` to `dsp58.Generate`) to emit the `CREG = 1` variant (saving `2,176` fabric FFs: `3,282` vs `5,458` routed FFs) for full-chip `tapa-infer`/SLASH flows.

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
| `rtl-impl/internal` (`w2a16_gptq_g128_axis`) | 48 | 3,932 | 0 | 5,458 | `+1.034` | `0.000` |
| `rtl-impl/integration` (`w2a16_gptq_g128_fixture`) | 48 | 4,559 | 0 | 7,913 | `+0.928` | `0.000` |
| `ip-check/rtl` (`w2a16_gptq_g128_axis.zip`) | 48 | 3,932 | 0 | 5,458 | `+1.057` | `0.000` |
| `ip-check/hls` (`dsp58_org_hls_w2a16_gptq_g128_hls_1_0.zip`) | 48 | 5,333 | 0 | 10,614 | `+0.309` | `+0.004` |

## Source Layout

- SpinalHDL: [W2A16GptqG128.scala](../rtl/spinal/src/w2a16_gptq_g128/W2A16GptqG128.scala)
- Generated RTL: `rtl/generated/w2a16_gptq_g128/w2a16_gptq_g128_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w2a16_gptq_g128/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w2a16_gptq_g128.hpp](../hls/include/dsp58/w2a16_gptq_g128.hpp), `hls/src/w2a16_gptq_g128/{model,top}.cpp`, `hls/tb/w2a16_gptq_g128/test.cpp`, `hls/scripts/w2a16_gptq_g128.json.in`
- Pure-Python oracle: `tests/w2a16_gptq_g128/{reference,test_reference}.py`
