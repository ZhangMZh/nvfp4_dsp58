# `NVFP4_BLOCK16` (`nvfp4_block16`)

Exact 16-element NVFP4 (`E2M1 x E2M1`) dot product with inline `E4M3` block-16 scaling on Versal DSP58. Global scaling and cross-block accumulation remain external. Steady-state throughput is `II=1` with full backpressure support.

## Precision Metadata

| Property | Value |
| --- | --- |
| `-DPRECISION` / Macro | `NVFP4_BLOCK16` / `DSP58_PRECISION_NVFP4_BLOCK16` (`ID = 10416`) |
| Slug | `nvfp4_block16` |
| Weights / Activations | E2M1 (4-bit) / E2M1 (4-bit) |
| Weight / Activation Scale Group | `16` (E4M3) / `16` (E4M3) |
| Compute Group | `16` elements per beat |
| Inline RTL Scaling | Yes (`DSP58_INLINE_BLOCK_SCALING = 1`) |

## Datapath Architecture

- **Exact integer mapping:** Decode each NVFP4 E2M1 nibble `x` as signed integer `q = 2*x` with magnitudes `{0, 1, 2, 3, 4, 6, 8, 12}`. The unscaled 16-element dot product is `Q = sum(q_a * q_b)`, representing `Q / 4` exactly.
- **Four `INT8` DSP58s for 16 products:** DSP58 provides a native three-product sum mode that DSP48E2 lacks (see [AMD's Versal DSP Engine architecture comparison](https://docs.amd.com/r/en-US/am004-versal-dsp-engine/Differences-from-Previous-Generations)). Each group of four feeds three unsigned 4-bit magnitudes and product signs (`NEGATE[2:0]`, `INMODEREG=1`) into Versal `DSP58` `INT8` Dot3 mode, while a 6-input LUT computes the fourth unsigned product and adds/subtracts it inside the DSP58 ALU through `Z=C`, `ALUMODE`, and `CARRYIN`. A two-level fabric adder tree combines the four group sums.
- **Inline E4M3 block-16 scaling:** Decompose each 8-bit E4M3 scale into a 4-bit unsigned mantissa, sign, and shift; multiply both mantissas in LUTs (`4x4` unsigned); apply the low 4 bits of the combined exponent shift before the `A` port of a fifth `INT24` `DSP58` (`NEGATE[0]` applying the combined scale sign, `A <= 225 * 2^15 < 2^23`); multiply by `Q`; and apply the remaining 0- or 16-bit coarse shift with a single 2:1 mux. The result is an exact signed 48-bit Q27.20 fixed-point value with no rounding loss.

## Interfaces and Bit Packing

| Module / Function | Reset | Role | Unstalled Latency |
| --- | --- | --- | ---: |
| `nvfp4_block16_core` | `rst` (active-high) | Core datapath with `ce` and `in_valid`/`out_valid` | `5` clocks (`II=1`) |
| `nvfp4_block16_axis` | `ap_rst` (active-high) | RTL AXI4-Stream wrapper | `5` clocks (`II=1`) |
| `nvfp4_block16_rtl` | `ap_rst` (active-high) | FIFO wrapper for Vitis HLS RTL blackbox | `5` clocks (`II=1`) |
| `nvfp4_block16_fixture` | `ap_rst` (active-high) | Integration testbench with input/output `axis_fifo2` | `7` clocks (`II=1`) |
| `nvfp4_block16_hls` | `ap_rst_n` (active-low) | HLS DATAFLOW AXI4-Stream top (`depth=2` FIFOs) | `9` clocks (`II=1`) |

- **Input stream (`144` bits, `s_axis` / `input`):** Low nibble is element 0.
  - `bits[63:0]`: `a[0..15]` (16 x 4-bit E2M1)
  - `bits[127:64]`: `b[0..15]` (16 x 4-bit E2M1)
  - `bits[135:128]`: `scale_a` (8-bit E4M3)
  - `bits[143:136]`: `scale_b` (8-bit E4M3)
- **Output stream (`64` bits, `m_axis` / `output`):**
  - `bits[47:0]`: Exact signed 48-bit Q27.20 result (`dot * 2^20`), zeroed when invalid
  - `bit[48]`: `invalid` flag (asserted if either E4M3 scale is NaN `0x7f` / `0xff`)
  - `bits[63:49]`: Zero

## Routed Versal V80 Metrics

Target: `xcv80-lsva4737-2MHP-e-S`, Vivado/Vitis 2025.1, `3.333333 ns` (300 MHz), `0.1 ns` OOC setup/hold uncertainty, `0` BRAM/URAM.

| Flow | DSP58 | Routed LUT | SRL LUT | FF | Setup Slack (ns) | Hold Slack (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rtl-impl/internal` (`nvfp4_block16_axis`) | 5 | 210 | 0 | 127 | `+0.638` | `+0.010` |
| `rtl-impl/integration` (`nvfp4_block16_fixture`) | 5 | 323 | 0 | 521 | `+0.660` | `+0.015` |
| `ip-check/rtl` (`nvfp4_block16_axis.zip`) | 5 | 210 | 0 | 127 | `+0.638` | `+0.010` |
| `ip-check/hls` (`dsp58_org_hls_nvfp4_block16_hls_1_0.zip`) | 5 | 419 | 0 | 922 | `+0.620` | `+0.012` |

## Source Layout

- SpinalHDL: [Nvfp4Block16.scala](../rtl/spinal/src/nvfp4_block16/Nvfp4Block16.scala)
- Generated RTL: `rtl/generated/nvfp4_block16/nvfp4_block16_{core,axis,rtl}.sv`
- RTL testbenches: `rtl/tb/nvfp4_block16/{fixture,tb_core,tb_stream}.sv`
- HLS header & sources: [nvfp4_block16.hpp](../hls/include/dsp58/nvfp4_block16.hpp), `hls/src/nvfp4_block16/{model,top}.cpp`, `hls/tb/nvfp4_block16/test.cpp`, `hls/scripts/nvfp4_block16.json.in`
- Pure-Python oracle: `tests/nvfp4_block16/{reference,test_reference}.py`
