# Hard Rules

Binding for every agent and human, whatever the task. Orientation and setup: `README.md`; user and developer docs: `docs/`.

Run build and verification commands via `zsh -lic '<command>'` (Vitis 2025.1, Vivado 2025.1, SLASH, VRT, and TAPA paths are configured in `.zshrc`).

## Architecture & Source Invariants

- Never share an RTL compute core across precisions. Each precision owns its own `<slug>/` slice across `rtl/`, `hls/`, `tests/`, and `docs/<slug>.md`, sharing only low-level primitives (`rtl/spinal/src/common/`, `rtl/tb/common/`, `hls/include/dsp58/bfp16_codec.hpp`, `tests/bfp16_common.py`).
- Keep precision metadata and strict 1:1 `<slug>` symmetry synchronized across `cmake/PrecisionRegistry.cmake`, `hls/include/dsp58/precision.hpp`, `tests/precision_registry.py`, and all per-precision files (enforced by `tests/test_taxonomy.py`).
- Never hand-edit `rtl/generated/<slug>/`. Edit `rtl/spinal/src/`, regenerate affected precisions sequentially via `rtl-gen` before running any RTL consumer, and include the regenerated files with the Scala change.
- Never run `rtl-gen` concurrently with simulation, implementation, or packaging, and never run the same CMake target concurrently inside one build directory.
- Keep `hls/include/dsp58/` strictly C++14-compatible and follow `.clang-format` for C++. Use four-space indentation and descriptive `snake_case` (PascalCase for Scala classes).
- Keep Python `unittest` oracles and RTL/HLS scoreboards independent of the implementation; never weaken exhaustive/boundary coverage, steady input `II=1`, fixed latencies (`NVFP4_BLOCK16`: 5/7/9; A16 precisions `W2A16_GPTQ_G128`, `W1P58A16_BITNET`, `W3A16_GPTQ_G128`, and `W1A16_BINARY_G256`: 9/11/13 clocks), or `0` SRL LUTs on A16 datapaths.
- Distribute project-owned code under `LICENSE` with SPDX headers. Never relabel third-party or AMD-generated files as MIT; preserve original notices and verify redistribution terms before shipping IP archives.

## Verification & Reporting

- Run checks relevant to the change across every affected precision.
- Include routed timing/resource evidence (`rtl-impl` and/or `ip-check`) for any datapath, timing, or interface change, and verify stalls, bubbles, CE pauses, reset (including mid-group reset for A16), and draining for interface changes.
- Always report exact commands executed, results, and any skipped checks; include tool version, target part, and clock period for hardware results.

## Commit Convention

- Use Conventional Commits: `<type>(<scope>): <imperative lowercase summary>` (subject <= 72 chars, no trailing period).
- Allowed types: `feat`, `fix`, `perf`, `refactor`, `test`, `build`, `docs`, `chore`.
- Preferred scopes: precision slug (`nvfp4_block16`, `w2a16_gptq_g128`, `w1p58a16_bitnet`, `w3a16_gptq_g128`, `w1a16_binary_g256`), layer (`rtl`, `hls`, `tests`, `build`, `docs`), or omit scope for repo-wide changes.
- Keep each commit focused on one logical change; always commit regenerated `rtl/generated/<slug>/` files together with the `rtl/spinal/src/` edit that produced them.
- Never commit or include in `dist` any build outputs (`build*/`), caches, `experiments/`, Vivado/Vitis logs/journals, or proprietary AMD files.

## Process

- Ask when unsure — never silently decide. Report blockers; no
  workarounds.
- Occam's Razor: the simplest mechanism meeting the contract; never
  multiply types, passes, crates, tests, or docs; delete speculative
  generality on sight.
- Never widen the plan: out-of-scope work is a blocker to report, not an
  invitation.
