# `W1P58A16_BITNET` (`w1p58a16_bitnet`)

Dedicated Versal DSP58 `INT24 ONE58` Hybrid (`M + C`) matrix-vector group engine specialized for BitNet 1.58-bit ternary weights (`w in {-1, 0, +1}`, per-tensor `[rows, 1]` BF16 weight scale) multiplied by 16-bit BFP-16 activations (`G128` shared exponent).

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
- **Hybrid `INT24 ONE58` multiplier + 4-input ternary `LUT6_2` co-execution (`64` `DSP58` slices, `1,024` `LUT6_2`s, zero `signLut`):**
  - **Even stripes `kA` (hardware `27x24` multiplier `M`):** Packs two ternary rows `(w0, w1)` into `A[26:0] = w1 * 2^24 + w0` multiplied by signed 16-bit `X_{kA}` on `B`, eliminating half of all fabric `LUT6_2` encoders (`-1,024` `LUT6_2`s).
  - **Odd stripes `kC` (4-input `LUT6_2` + port `C`):** Because ternary weights never compute `-2*X`, the 5th LUT shift input `X[2b-1]` and all `64` odd-stripe `signLut` sites are eliminated (`1,024` 4-input `TernaryPairInitHex` / `TernaryBiasedMsbPairInitHex` primitives, encoding `U0[15:0] = Y0 + 2^15` on even rows and signed `Y1[15:0]` on odd rows into `W = C` with static `OPMODE = 0x185 / 0x195`, `OPMODEREG=0`, `MREG=0`).
  - **Zero-borrow wire unpacking & single-bit bias cancellation:** Head slices (`j=0`) wire `+3*2^17` on `C_0[18:17] = 2'b11`, keeping sub-chain lane-0 sums strictly positive (`[+262,148, +786,424]`, `P[23:21] === 3'b000`, zero borrow into bit 24) and cancelling the `2^23` group bias via `^ 24'h800000` (`256 MAC/cycle`, `0` SRL LUTs). Compared to `w2a16_gptq_g128`, removing all `64` `signLut` sites and shrinking `fabricC` from `34` to `32` bits saves `64` routed LUTs and `128` FFs.
- **`INTERNAL_CREG` hold-repair option:** Checked-in RTL defaults to `fabricC = true` (`CREG = 0` with a 32-bit resettable `dont_touch` fabric C register) for OOC `0.1 ns` hold closure (`WHS >= 0.000 ns`); `-DINTERNAL_CREG=ON` / `--internal-creg` emits the `CREG = 1` variant for full-chip flows.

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
| `rtl-impl/internal` (`w1p58a16_bitnet_axis`) | 64 | 2,324 (`-64` vs W2A16) | 0 | 5,701 (`-128` vs W2A16) | `+0.745` | `+0.002` |
| `rtl-impl/integration` (`w1p58a16_bitnet_fixture`) | 64 | 2,953 (`-62` vs W2A16) | 0 | 8,154 (`-128` vs W2A16) | `+0.779` | `0.000` |
| `ip-check/rtl` (`w1p58a16_bitnet_axis.zip`) | 64 | 2,324 (`-64` vs W2A16) | 0 | 5,701 (`-128` vs W2A16) | `+0.743` | `+0.002` |
| `ip-check/hls` (`dsp58_org_hls_w1p58a16_bitnet_hls_1_0.zip`) | 64 | 3,602 (`-65` vs W2A16) | 0 | 10,804 (`-128` vs W2A16) | `+0.572` | `+0.001` |

## Source Layout

- SpinalHDL: [W1P58A16Bitnet.scala](../rtl/spinal/src/w1p58a16_bitnet/W1P58A16Bitnet.scala)
- Generated RTL: `rtl/generated/w1p58a16_bitnet/w1p58a16_bitnet_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/w1p58a16_bitnet/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [w1p58a16_bitnet.hpp](../hls/include/dsp58/w1p58a16_bitnet.hpp), `hls/src/w1p58a16_bitnet/{model,top}.cpp`, `hls/tb/w1p58a16_bitnet/test.cpp`, `hls/scripts/w1p58a16_bitnet.json.in`
- Pure-Python oracle: `tests/w1p58a16_bitnet/{reference,test_reference}.py`
