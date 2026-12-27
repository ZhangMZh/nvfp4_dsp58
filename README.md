# Low-Bit Quantization Kernels on Versal DSP58 (`dsp58_lowbit`)

Exact Versal DSP58 dot-product and low-bit matrix-vector arithmetic primitives with unified precision naming, strict per-precision RTL/HLS/test separation, explicit scale-sharing granularity metadata, AXI4-Stream / FIFO RTL wrappers, Vitis HLS DATAFLOW blackbox integration, and independent pure-Python oracles. Quantization formats and numerical results are aligned with Humming.

## Supported Precisions

Select a precision at configure time with `-DPRECISION=<NAME>`. Each precision defines synchronized compile-time macros (`DSP58_PRECISION_<NAME>`, `DSP58_PRECISION_ID`, `DSP58_WEIGHT_BITS`, `DSP58_ACT_BITS`, `DSP58_WEIGHT_SCALE_GROUP_SIZE`, `DSP58_ACT_SCALE_GROUP_SIZE`, `DSP58_COMPUTE_GROUP_SIZE`, `DSP58_INLINE_BLOCK_SCALING`, `DSP58_WEIGHT_SCALE_PER_TENSOR`) across [PrecisionRegistry.cmake](cmake/PrecisionRegistry.cmake), [precision.hpp](hls/include/dsp58/precision.hpp), and [precision_registry.py](tests/precision_registry.py).

| `-DPRECISION` | Slug (`<slug>`) | Weights | Activations | Weight / Act Scale Group | Compute Group | Inline Scaling | Architecture & Metrics |
| --- | --- | --- | --- | --- | ---: | :---: | --- |
| `NVFP4_BLOCK16` | `nvfp4_block16` | E2M1 (4b) | E2M1 (4b) | `16` (E4M3) / `16` (E4M3) | `16` | Yes | [docs/nvfp4_block16.md](docs/nvfp4_block16.md) |
| `W2A16_GPTQ_G128` | `w2a16_gptq_g128` | INT2 `{-2,-1,0,+1}` (2b) | BF16 -> BFP-16 (16b) | `128` (BF16) / `128` (`E_g`) | `128` | No | [docs/w2a16_gptq_g128.md](docs/w2a16_gptq_g128.md) |
| `W1P58A16_BITNET` | `w1p58a16_bitnet` | Ternary `{-1,0,+1}` (1.58b) | BF16 -> BFP-16 (16b) | `0` (per-tensor BF16) / `128` (`E_g`) | `128` | No | [docs/w1p58a16_bitnet.md](docs/w1p58a16_bitnet.md) |
| `W3A16_GPTQ_G128` | `w3a16_gptq_g128` | INT3 `{-4..+3}` (3b) | BF16 -> BFP-16 (16b) | `128` (BF16) / `128` (`E_g`) | `128` | No | [docs/w3a16_gptq_g128.md](docs/w3a16_gptq_g128.md) |
| `W1A16_BINARY_G256` | `w1a16_binary_g256` | Binary `{-1,+1}` (1b) | BF16 -> BFP-16 (16b) | `256` (BF16) / `256` (`E_g`) | `256` | No | [docs/w1a16_binary_g256.md](docs/w1a16_binary_g256.md) |

`0` (`dsp58::kScalePerTensor` / `SCALE_PER_TENSOR`) denotes per-tensor / per-channel (full-`K`) scaling rather than sub-`K` grouping.

### Routed Versal V80 Summary

Out-of-context routed results for `<slug>_axis` on `xcv80-lsva4737-2MHP-e-S` (Vivado/Vitis 2025.1, `0.1 ns` setup/hold uncertainty, `0` SRL LUTs, `0` BRAM/URAM):

| Precision (`<slug>_axis`) | Clock (ns / MHz) | DSP58 | Routed LUT / FF | Setup / Hold Slack (ns) | Input / Output Widths | Unstalled Latency (Core / Int / HLS) |
| --- | ---: | ---: | ---: | ---: | --- | --- |
| `NVFP4_BLOCK16` | `3.333333` / 300 | 5 | 210 / 127 | `+0.638` / `+0.010` | `144` / `64` bits | `5` / `7` / `9` clocks (`II=1`) |
| `W2A16_GPTQ_G128` | `4.0` / 250 | 48 | 3,932 / 5,458 | `+1.034` / `0.000` | `512 + 512` / `192` bits | `9` / `11` / `13` clocks (pkt `II=1`, grp `II=4`) |
| `W1P58A16_BITNET` | `4.0` / 250 | 64 | 2,324 / 5,701 | `+0.745` / `+0.002` | `512 + 512` / `192` bits | `9` / `11` / `13` clocks (pkt `II=1`, grp `II=4`) |
| `W3A16_GPTQ_G128` | `4.0` / 250 | 32 | 4,233 / 3,871 | `+1.129` / `+0.005` | `512 + 512` / `200` bits | `9` / `11` / `13` clocks (4 act + 6 wt, grp `II=8`) |
| `W1A16_BINARY_G256` | `4.0` / 250 | 32 | 2,738 / 4,374 | `+1.130` / `+0.008` | `512 + 512` / `192` bits | `9` / `11` / `13` clocks (8 act + 4 wt, grp `II=8`) |

## Directory Layout

Every active precision `<slug>` follows a strict 1:1 layout enforced by [test_taxonomy.py](tests/test_taxonomy.py):

- `cmake/`: `PrecisionRegistry.cmake` (single source of truth), `Config.cmake.in`, `RunTool.cmake`, `CheckIP.cmake`, `Dist.cmake`.
- `docs/`: Per-precision architecture notes (`<slug>.md`) and Vivado/HLS integration guide ([integration.md](docs/integration.md)).
- `rtl/spinal/src/`: Shared primitive wrappers (`common/{Dsp58,Dsp58Mac,Dsp58Simd,Lut62}.scala`), per-precision cores (`<slug>/*.scala`), and `Generate.scala`.
- `rtl/generated/<slug>/`: Checked-in SystemVerilog (`<slug>_core.sv`, `<slug>_axis.sv`, `<slug>_rtl.sv`). Never hand-edit.
- `rtl/tb/`: Shared `common/{axis_fifo2.sv,tb_dsp58_simd_smoke.sv}` and per-precision `<slug>/{fixture.sv,tb_core.sv,tb_stream.sv}`.
- `rtl/scripts/`: Shared generation, XSim simulation, Vivado OOC implementation, IP packaging, and relocated IP verification scripts.
- `hls/include/dsp58/`: C++14 headers (`precision.hpp`, `bfp16_codec.hpp`, `<slug>.hpp`).
- `hls/`: Per-precision `src/<slug>/{model.cpp,top.cpp}`, `tb/<slug>/test.cpp`, `scripts/<slug>.json.in`, and shared `scripts/{run.cmake,run.tcl}`.
- `tests/`: `precision_registry.py`, `test_taxonomy.py`, `bfp16_common.py`, and per-precision pure-Python independent oracles `<slug>/{reference.py,test_reference.py}`.
- `build*/`: Disposable out-of-source build directories (ignored by Git and `dist`).

## Prerequisites

- **Core / Python tests:** CMake 3.20+, Python 3.9+ (stdlib only), and Ninja.
- **Hardware simulation, implementation, HLS, and IP flows:** Licensed AMD Vivado/Vitis 2025.1 with UNISIM sourced in the environment before configuring; repository and build paths used by Vitis HLS must not contain spaces.
- **RTL regeneration (`rtl-gen`):** JDK 21 and sbt 1.10.2 (Scala 2.13.14 and SpinalHDL 1.15.0 are pinned in `rtl/spinal/`). Checked-in SystemVerilog under `rtl/generated/` is ready to use without sbt.

## Build and Testing

Use separate out-of-source build directories per precision or device/clock variant (`-DPRECISION=...`, `-DPART=...`, `-DCLOCK_NS=...`, `-DINTERNAL_CREG=ON|OFF`):

```sh
cmake -S . -B build-nvfp4  -G Ninja -DPRECISION=NVFP4_BLOCK16
cmake -S . -B build-w2a16  -G Ninja -DPRECISION=W2A16_GPTQ_G128
cmake -S . -B build-bitnet -G Ninja -DPRECISION=W1P58A16_BITNET
cmake -S . -B build-w3a16  -G Ninja -DPRECISION=W3A16_GPTQ_G128
cmake -S . -B build-w1a16  -G Ninja -DPRECISION=W1A16_BINARY_G256

# 1. Pure-Python taxonomy, directory symmetry, and independent oracle unit tests
ctest --test-dir build-nvfp4 --output-on-failure

# 2. Quick functional checks (direct core RTL sim + HLS C-sim)
cmake --build build-nvfp4 --target rtl-sim-core hls-csim --parallel 2

# 3. Full RTL simulation (includes rtl-sim-smoke for A16) and HLS C/RTL cosim
cmake --build build-nvfp4 --target rtl-sim hls-cosim --parallel 2

# 4. Routed out-of-context timing and resource implementation
cmake --build build-nvfp4 --target rtl-impl --parallel 2
```

### Verification Coverage

- **`ctest` (`taxonomy` + `reference`):** Validates cross-layer precision metadata and `<slug>` symmetry plus independent Python oracles (exhaustive NVFP4 E2M1 pairs, signed zeros, extrema, all 65,536 E4M3 scale pairs, NaN/invalid handling; exhaustive 65,536-pattern BF16 G128/G256 windows, exhaustive 65,535-value W2A16 48-DSP `ONE58` `19+19+20` 3-row (`Int2DualBiasedSignPairInitHex`) zero-borrow proof, exhaustive 65,535-value BitNet ternary `LUT6_2` + sign-extension proof, exhaustive 64-pair W3A16 32-DSP Hybrid `M + C` (`A34` / `C42` + `Int3LsbPairInitHex` `LUT6_2`) and 4-phase `512b -> 384b` gearbox proof, exhaustive W1A16 8-row shared `S+/S-` 17-bit mux-XOR and `512b -> 256b` half-slice proof, offset-binary / BitNet code validation, lane isolation, and 24-bit/25-bit range checks).
- **`rtl-sim` & `hls-cosim`:** Covers native core (`rtl-sim-core`), AXI4-Stream (`rtl-sim-axis`), FIFO (`rtl-sim-fifo`), integration fixture (`rtl-sim-integration`), UNISIM `DSP58 TWO24` & `INT24 ONE58` smoke (`rtl-sim-smoke` for A16), HLS C-sim (`hls-csim`), and Vitis HLS random-stall cosim + external SystemVerilog scoreboard (`hls-cosim`), including stalls, bubbles, CE pauses, resets (including mid-group reset for A16), and draining.
- **`rtl-impl`:** Verifies routed timing closure (`0.1 ns` setup/hold uncertainty), exact DSP58 counts/modes, `0` SRL LUTs (A16), `0` BRAM/URAM, and positive boundary interface slacks across standalone `_axis` and `_fixture` builds.

### Regenerating RTL

After editing `rtl/spinal/src/`, run `rtl-gen` **sequentially** across affected precisions before invoking any RTL consumer (never run generation alongside simulation, implementation, or packaging, or run the same target concurrently inside one build directory):

```sh
cmake --build build-nvfp4  --target rtl-gen
cmake --build build-w2a16  --target rtl-gen
cmake --build build-bitnet --target rtl-gen
cmake --build build-w3a16  --target rtl-gen
cmake --build build-w1a16  --target rtl-gen
```

## IP Export, Integration, and Distribution

```sh
cmake --build <build-dir> --target rtl-ip hls-ip --parallel 2  # Package RTL & HLS IP zips
cmake --build <build-dir> --target ip-check --parallel 2       # Relocated IP import + routed check
cmake --build <build-dir> --target dist                        # Clean source archive (dsp58_lowbit-source.tar.gz)
```

For Vivado Block Design IP import steps, archive tables, and reusing `<slug>_rtl` blackboxes inside downstream Vitis HLS `DATAFLOW` projects, see [docs/integration.md](docs/integration.md).

[MIT License](LICENSE).
