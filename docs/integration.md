# IP Export and Integration

How to package RTL/HLS IP archives, validate relocated packages, import IP into Vivado Block Design, and reuse the RTL blackbox inside a downstream Vitis HLS `DATAFLOW` design.

## Export and Relocated Verification

Run inside the build directory configured for the target `-DPRECISION=<NAME>`:

```sh
cmake --build <build-dir> --target rtl-ip hls-ip --parallel 2
# Relocated-package import + out-of-context synthesis/place/route check:
cmake --build <build-dir> --target ip-check --parallel 2
# Clean source distribution archive (dsp58_lowbit-source.tar.gz):
cmake --build <build-dir> --target dist
```

## Vivado Block Design

Archive paths below are relative to `<build-dir>`:

| `-DPRECISION` | IP Package | Archive | IP Name | Reset Polarity |
| --- | --- | --- | --- | --- |
| `NVFP4_BLOCK16` | RTL AXIS IP | `rtl-ip/nvfp4_block16_axis.zip` | `nvfp4_block16_axis` | `ap_rst` (active-high) |
| `NVFP4_BLOCK16` | HLS DATAFLOW IP | `hls-ip/project/solution/impl/ip/dsp58_org_hls_nvfp4_block16_hls_1_0.zip` | `nvfp4_block16_hls` | `ap_rst_n` (active-low) |
| `W2A16_GPTQ_G128` | RTL AXIS IP | `rtl-ip/w2a16_gptq_g128_axis.zip` | `w2a16_gptq_g128_axis` | `ap_rst` (active-high) |
| `W2A16_GPTQ_G128` | HLS DATAFLOW IP | `hls-ip/project/solution/impl/ip/dsp58_org_hls_w2a16_gptq_g128_hls_1_0.zip` | `w2a16_gptq_g128_hls` | `ap_rst_n` (active-low) |
| `W1P58A16_BITNET` | RTL AXIS IP | `rtl-ip/w1p58a16_bitnet_axis.zip` | `w1p58a16_bitnet_axis` | `ap_rst` (active-high) |
| `W1P58A16_BITNET` | HLS DATAFLOW IP | `hls-ip/project/solution/impl/ip/dsp58_org_hls_w1p58a16_bitnet_hls_1_0.zip` | `w1p58a16_bitnet_hls` | `ap_rst_n` (active-low) |
| `W3A16_GPTQ_G128` | RTL AXIS IP | `rtl-ip/w3a16_gptq_g128_axis.zip` | `w3a16_gptq_g128_axis` | `ap_rst` (active-high) |
| `W3A16_GPTQ_G128` | HLS DATAFLOW IP | `hls-ip/project/solution/impl/ip/dsp58_org_hls_w3a16_gptq_g128_hls_1_0.zip` | `w3a16_gptq_g128_hls` | `ap_rst_n` (active-low) |
| `W1A16_BINARY_G256` | RTL AXIS IP | `rtl-ip/w1a16_binary_g256_axis.zip` | `w1a16_binary_g256_axis` | `ap_rst` (active-high) |
| `W1A16_BINARY_G256` | HLS DATAFLOW IP | `hls-ip/project/solution/impl/ip/dsp58_org_hls_w1a16_binary_g256_hls_1_0.zip` | `w1a16_binary_g256_hls` | `ap_rst_n` (active-low) |

Unzip the selected archive, then register the unpacked directory containing `component.xml` in your Vivado project's IP repository:

```tcl
set_property ip_repo_paths [list /path/to/unpacked_ip] [current_project]
update_ip_catalog
```

In Block Design, use **Add IP**, select the exported IP, and connect clock, reset, and AXI4-Stream ports:

- `NVFP4_BLOCK16`: single `144`-bit input stream (`s_axis` / `input_r`) and `64`-bit output stream (`m_axis` / `output_r`).
- `W2A16_GPTQ_G128` / `W1P58A16_BITNET`: dual `512`-bit input streams (`s_axis_act` / `act`, `s_axis_weight` / `weight`) and `192`-bit output stream (`m_axis` / `output_r`).
- `W3A16_GPTQ_G128`: multi-rate dual `512`-bit input streams (`s_axis_act` / `act` read 4 beats/group, `s_axis_weight` / `weight` read 6 beats/group) and `200`-bit (`8 x int25`) output stream (`m_axis` / `output_r`).
- `W1A16_BINARY_G256`: multi-rate dual `512`-bit input streams (`s_axis_act` / `act` read 8 beats/group, `s_axis_weight` / `weight` read 4 beats/group) and `192`-bit (`8 x int24`) output stream (`m_axis` / `output_r`).
- Match reset polarity (`ap_rst` active-high for RTL IPs, `ap_rst_n` active-low for HLS IPs).

## Reuse Inside a Vitis HLS Design

Run `hls-csim` in `<build-dir>` to generate the configured blackbox descriptor for your precision:

| `-DPRECISION` | Header (`hls/include/`) | Descriptor (`<build-dir>/hls-csim/`) | Blackbox Function | Required Compile Defines |
| --- | --- | --- | --- | --- |
| `NVFP4_BLOCK16` | `dsp58/nvfp4_block16.hpp` | `nvfp4_block16.json` | `nvfp4_block16_rtl` | `-DDSP58_PRECISION_NVFP4_BLOCK16=1` |
| `W2A16_GPTQ_G128` | `dsp58/w2a16_gptq_g128.hpp` | `w2a16_gptq_g128.json` | `w2a16_gptq_g128_rtl` | `-DDSP58_PRECISION_W2A16_GPTQ_G128=1 -DAP_INT_MAX_W=2048` |
| `W1P58A16_BITNET` | `dsp58/w1p58a16_bitnet.hpp` | `w1p58a16_bitnet.json` | `w1p58a16_bitnet_rtl` | `-DDSP58_PRECISION_W1P58A16_BITNET=1 -DAP_INT_MAX_W=2048` |
| `W3A16_GPTQ_G128` | `dsp58/w3a16_gptq_g128.hpp` | `w3a16_gptq_g128.json` | `w3a16_gptq_g128_rtl` | `-DDSP58_PRECISION_W3A16_GPTQ_G128=1 -DAP_INT_MAX_W=2048` |
| `W1A16_BINARY_G256` | `dsp58/w1a16_binary_g256.hpp` | `w1a16_binary_g256.json` | `w1a16_binary_g256_rtl` | `-DDSP58_PRECISION_W1A16_BINARY_G256=1 -DAP_INT_MAX_W=2048` |

Register the generated blackbox JSON and include `hls/include` with `-std=c++14` in your Vitis HLS project Tcl:

```tcl
set flags "-std=c++14 -I/path/to/dsp58_lowbit/hls/include -DDSP58_PRECISION_<NAME>=1 -DAP_INT_MAX_W=2048"
add_files your_top.cpp -cflags $flags
add_files -blackbox /path/to/<build-dir>/hls-csim/<slug>.json
```

Call `<slug>_rtl` from a `#pragma HLS DATAFLOW` region over internal `hls::stream` channels. For A16 precisions (`W2A16_GPTQ_G128`, `W1P58A16_BITNET`, `W3A16_GPTQ_G128`, `W1A16_BINARY_G256`), size connecting internal streams with `#pragma HLS STREAM variable=... depth=2` (without `impl=srl`) so Vivado synthesizes pure flip-flop FIFOs (`0` SRLs) that close `0.1 ns` OOC hold timing; see the reference DATAFLOW wrappers:

- [hls/src/nvfp4_block16/top.cpp](../hls/src/nvfp4_block16/top.cpp)
- [hls/src/w2a16_gptq_g128/top.cpp](../hls/src/w2a16_gptq_g128/top.cpp)
- [hls/src/w1p58a16_bitnet/top.cpp](../hls/src/w1p58a16_bitnet/top.cpp)
- [hls/src/w3a16_gptq_g128/top.cpp](../hls/src/w3a16_gptq_g128/top.cpp)
- [hls/src/w1a16_binary_g256/top.cpp](../hls/src/w1a16_binary_g256/top.cpp)
