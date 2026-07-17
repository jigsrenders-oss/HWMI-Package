# HWMI-Package v0.2.0

> First real release. The v0.1.0 stub (signed but empty) is superseded by this build.

## What's in the box

| Component | Size | Source | Notes |
|---|---|---|---|
| `d3d11.dll` | 2.9 MB | `_hwmi/` (Bo3b/3Dmigoto, Jul 2025 build) | 3DMigoto chain-load DLL |
| `d3dcompiler_47.dll` | 4.9 MB | `_hwmi/` | D3D shader compiler shim |
| `3DMigoto Loader.exe` | 29 KB | `_hwmi/` | Optional external loader (XXMI uses its own launch path) |
| `d3dx.ini` | 56 KB | `_hwmi/` + HW shader overrides | Loader config + gui_collect `analyse_options` |
| `Core/HWMI/main.ini` | 12 KB | `_hwmi/`, version 1.01 → **1.02** | HWMI engine entry point; runtime `[ShaderOverrideCharacterRoot]` and `[ShaderOverrideSkin]` |
| `Core/HWMI/{d3dx_patch,BatchedPose,BatchedPose_SRMI,help}.ini` | 7 KB | `_hwmi/` | HW-specific pose / patch / help config |
| `Core/HWMI/{Fonts,Notifications,Shaders}/` | 16 KB + 4 KB + 70 KB | `_hwmi/` | LiberationSans-Bold font + guide MDs + MultiSkinning{1-4}VG.hlsl + TextPrinter.hlsl |
| `Core/Debugger/` | 130 KB | `_hwmi/` | Debugger subsystem (ini + fonts + shaders + notifications) |
| `Core/Sucrose.png` | 8 KB | `_hwmi/` | Branding image |
| `Mods/Kalma-Default[BASIC]/Kalma-Default.ini` | 128 B | game folder | **Placeholder only** — validator-required, no functional mod |
| `Mods/Hunting.ini` | 254 B | game folder | Portable hunting config (picked up by `include_recursive=Mods`) |
| `tools/gui_collect/` | 3.2 MB | `Template package files/gui_collect/` (cleaned) | HW-patched Python tool, see `tools/README.md` |
| `tools/README.md` | 3.5 KB | new | gui_collect install/usage for HW + hash-refresh procedure |

**Total**: 5.3 MB compressed (170 files in zip, 16 MB uncompressed)

## Hashes (pinned — may need refresh after HW patches)

| Where | Hash | Type | Purpose |
|---|---|---|---|
| `Core/HWMI/main.ini` `[ShaderOverrideCharacterRoot]` | `e8425f64cfb887cd` | runtime 3DMigoto | Char body hook |
| `Core/HWMI/main.ini` `[ShaderOverrideSkin]` | `01b83059ad73cf7e` | runtime 3DMigoto | Skin chain |
| `d3dx.ini` `[ShaderOverride.HorizonWalker1]` | `09d91b2eee7e232f` | gui_collect analyse | Dump target 1 |
| `d3dx.ini` `[ShaderOverride.HorizonWalker2]` | `3b4f1b1749cd3030` | gui_collect analyse | Dump target 2 |

All four hashes come from Sept 2025 HW build (appid 3279780). After a HW patch, refresh both runtime overrides (re-dump via gui_collect, run `targeted_analysis.py`) AND both gui_collect overrides.

## Known limitations (v0.2.0)

1. **Hash staleness** as above — package may load but character mods may not visually apply until hashes are refreshed.
2. **`gui_collect` GUI does not expose `hw` as an `active_game` option** — only `hsr`, `gi`, `zzz`, `hi3`. Workaround: set `active_game = "hsr"` in `config.json`; the targeted-analysis HW hashes still fire. Proper schema fix deferred to v0.3.0.
3. **No test mod** — `Examples/` is empty. End-to-end validation (launch HW → dump KALMA → mod → visually confirm) is blocked on a fully-installed Steam client.
4. **No `KALMA` functional mod** — the `Kalma-Default[BASIC]/` directory contains only the validator-required placeholder. The pre-game-update KALMA mod is broken; no replacement is shipping yet.
5. **`tools/gui_collect` is Python source, not a compiled `.exe`** — requires Python 3.9+ on the user's system to run. Untested under Wine/Proton on Linux.

## Verification

`validate_package.py` (the game's own contract) passes against this package — see
`stubs/HWMI-Package/releases/HWMI-PACKAGE-v0.2.0.zip` extracted into a game-install-shaped
root. Required-files list, required-includes, required root values, and referenced-path
checks all pass.

## Signature

- MGYCMQDV52OfpjIYEeFqFcvF5PvbMzN0WAkPVfcorBw3D4mcrwqjvxDalKzwy8QD0Te50BECMQCQP/i/qp7lj+LkcYllCqR/6nNPWAgCfsP8kDKaWisprMJ9mdgW+qHyqMvAghCA2KM=