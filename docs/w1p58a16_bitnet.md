# `W1P58A16_BITNET` (`w1p58a16_bitnet`)

Dedicated Versal DSP58 `TWO24` SIMD matrix-vector group engine specialized for BitNet 1.58-bit ternary weights (`w in {-1, 0, +1}`, per-tensor `[rows, 1]` BF16 weight scale) multiplied by 16-bit BFP-16 activations (`G128` shared exponent).

## Precision Metadata

| Property | Value |
| --- | --- |
| `-DPRECISION` / Macro | `W1P58A16_BITNET` / `DSP58_PRECISION_W1P58A16_BITNET` (`ID = 15816`) |
| Slug | `w1p58a16_bitnet` |
| Weights / Activations | Ternary `{-1, 0, +1}` (1.58-bit in 2-bit, forbids `2'b10`) / BF16 -> BFP-16 (16-bit) |
| Weight / Activation Scale Group | `0` (`kScalePerTensor`, per-tensor BF16) / `128` (external BFP-16 `E_g`) |
| Compute Group | `128` elements (4 packets x 32 stripes x 8 rows) |
| Inline RTL Scaling | No (`DSP58_INLINE_BLOCK_SCALING = 0`, `DSP58_WEIGHT_SCALE_PER_TENSOR = 1`) |

## Datapath Architecture

- **Ternary weight encoding:** Encodes `w in {-1, 0, +1}` as `{2'b11, 2'b00, 2'b01}`. Code `2'b10` is strictly forbidden (validated by the Python oracle and C-model).
- **4-input ternary `LUT6_2` optimization (`2,048` primitives, zero `signLut`):** Because ternary weights never compute `-2*X`, the 5th LUT shift input `X[2b-1]` is eliminated (`I4 = 0`):
  - `2,048` 4-input `TernaryPairInitHex = "33C033C055A055A0"` `LUT6_2` primitives compute `O5 = (c0 | c1) & (x0 ^ c1)` and `O6 = (c0 | c1) & (x1 ^ c1)`.
  - All `128` `signLut` sites required by `w2a16_gptq_g128` are removed and replaced by direct wire sign-extension from `out(15)` to 24 bits (verified exhaustively across all `65,535` signed values `|X| <= 32767`).
  - Compared to `w2a16_gptq_g128`, this eliminates `128` routed LUTs (`3,317` vs `3,445`) and reduces input fan-in/routing congestion, improving setup timing slack on V80.
- **64 multiplier-free `DSP58 TWO24` SIMD slices:** Identical 4 row-pairs x 4 sub-chains x length-4 `PCOUT -> PCIN` cascade topology (`256 MAC/cycle`, `0` SRL LUTs) and `INTERNAL_CREG` option (`fabricC = true` default for OOC hold closure; `-DINTERNAL_CREG=ON` / `--internal-creg` for full-chip `CREG = 1` flows).

## Interfaces and Bit Packing

| Module / Function | Reset | Role | Unstalled Latency |
| --- | --- | --- | ---: |
| `w1p58a16_bitnet_core` | `rst` (active-high) | Core datapath (`ce`, `in_valid`/`out_valid`) | `9` clocks (pkt `II=1`, grp `II=4`) |
| `w1p58a16_bitnet_axis` | `ap_rst` (active-high) | Dual-input RTL AXI4-Stream wrapper | `9` clocks (pkt `II=1`, grp `II=4`) |
| `w1p58a16_bitnet_rtl` | `ap_rst` (active-high) | Dual-FIFO wrapper for Vitis HLS RTL blackbox | `9` clocks (pkt `II=1`, grp `II=4`) |
| `w1p58a16_bitnet_fixture` | `ap_rst` (active-high) | Integration testbench with `axis_fifo2` boundaries | `11` clocks (pkt `II=1`, grp `II=4`) |
| `w1p58a16_bitnet_hls` | `ap_rst_n` (active-low) | HLS DATAFLOW AXI4-Stream top (`depth=2` FIFOs) | `13` clocks (pkt `II=1`, grp `II=4`) |

- **Activation stream (`512` bits, `s_axis_act` / `act`):** 32 signed 16-bit BFP-16 elements (`X_k` in `bits[16*k +: 16]`, `|X_k| <= 32767`).
- **Weight stream (`512` bits, `s_axis_weight` / `weight`):** 32 stripes x 8 rows of 2-bit ternary codes in `{2'b00, 2'b01, 2'b11}` (row `r` of stripe `k` in `bits[2*(8*k + r) +: 2]`).
- **Output stream (`192` bits, `m_axis` / `output`):** 8 exact signed 24-bit group partials `sum(w * X)` emitted once per 4 accepted packets (row `r` in `bits[24*r +: 24]`).

## Routed Versal V80 Metrics

Target: `xcv80-lsva4737-2MHP-e-S`, Vivado/Vitis 2025.1, `4.0 ns` (250 MHz), `0.1 ns` OOC setup/hold uncertainty, `0` BRAM/URAM.

| Flow | DSP58 | Routed LUT | SRL LUT | FF | Setup Slack (ns) | Hold Slack (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rtl-impl/internal` (`w1p58a16_bitnet_axis`) | 64 | 3,317 (`-128` vs W2A16) | 0 | 7,365 | `+0.953` | `0.000` |
| `rtl-impl/integration` (`w1p58a16_bitnet_fixture`) | 64 | 3,946 (`-127` vs W2A16) | 0 | 9,818 | `+0.707` | `0.000` |
| `ip-check/rtl` (`w1p58a16_bitnet_axis.zip`) | 64 | 3,317 (`-128` vs W2A16) | 0 | 7,365 | `+1.049` | `0.000` |
| `ip-check/hls` (`dsp58_org_hls_w1p58a16_bitnet_hls_1_0.zip`) | 64 | 4,556 (`-127` vs W2A16) | 0 | 12,471 | `+0.734` | `0.000` |

## Source Layout

- SpinalHDL: [W1P58A16Bitnet.scala](../rtl/spinal/src/w1p58a16_bitnet/W1P58A16Bitnet.scala)
- Generated RTL: `rtl/generated/w1p58a16_bitnet/w1p58a16_bitnet_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w1p58a16_bitnet/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w1p58a16_bitnet.hpp](../hls/include/dsp58/w1p58a16_bitnet.hpp), `hls/src/w1p58a16_bitnet/{model,top}.cpp`, `hls/tb/w1p58a16_bitnet/test.cpp`, `hls/scripts/w1p58a16_bitnet.json.in`
- Pure-Python oracle: `tests/w1p58a16_bitnet/{reference,test_reference}.py`
