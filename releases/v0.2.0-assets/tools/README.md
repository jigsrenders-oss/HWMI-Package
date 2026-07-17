# HWMI-Package tools — gui_collect for Horizon Walker

This directory contains `gui_collect/`, a 3DMigoto companion tool for dumping character
mesh/shader data at runtime. It is forked from upstream
[Petrascyll/gui_collect](https://github.com/Petrascyll/gui_collect) with **HW-specific
patches** added in `backend/analysis/targeted_analysis.py` (the `[ShaderOverride.HorizonWalker*]`
shader hashes).

## What's inside

```
gui_collect/
├── collect.py                # entry point (Python 3.9+)
├── launch.bat                # Windows launcher
├── config.json               # gui_collect user config
├── LICENSE
├── README.md                 # upstream gui_collect README
├── modules/                  # texconv.exe, texdiag.exe (DDS conversion)
├── backend/{analysis,config,utils}/   # Python source
├── frontend/                 # Tk GUI
├── resources/                # icons, fonts
├── include/, _Extracted/, Test/
```

## HW support status (this v0.2.0 build)

- **HW shader hashes are present** in `backend/analysis/targeted_analysis.py:193-201`:
  - `[ShaderOverride.HorizonWalker1]` → `09d91b2eee7e232f`
  - `[ShaderOverride.HorizonWalker2]` → `3b4f1b1749cd3030`
- These hashes are **also mirrored into the package's `d3dx.ini`** so gui_collect can find them
  via `analyse_options = ...` directives.
- **The GUI's game-selector does NOT yet expose "Horizon Walker" as an `active_game` option**
  (`config.json` only knows `hsr`, `gi`, `zzz`, `hi3`). **Workaround for v0.2.0**:
  set `active_game` to `"hsr"` in `config.json` — the targeted_analysis HW hashes will still
  fire correctly during hunting. Adding a proper `hw` schema option is deferred to v0.3.0.

## Running on Windows

1. Install Python 3.9+ (https://www.python.org/downloads/windows/)
2. Open `gui_collect/launch.bat` — auto-detects Python and launches the GUI
3. Or manually: `python collect.py`

## Running on Linux (Proton-GE/Wine)

This is **untested** for v0.2.0. Wine should run the Python source and Tk frontend, but
no one has verified the gui_collect.exe substitute works under Wine yet. If you try it
and hit issues, file a bug at the launcher repo and we'll fix in v0.3.0.

## Hash staleness — known limitation

The HW shader hashes were extracted from a Sept 2025 HW build (game appid 3279780). Each
HW patch may invalidate these. **Symptom of stale hashes**: mods load but don't visually
apply to character meshes.

**How to refresh after a HW patch**:
1. Run HW under 3DMigoto (via HWMI-Launcher)
2. Enable hunting mode (F12 toggles user guide)
3. Use gui_collect to dump fresh frame analysis
4. Run `targeted_analysis.py` against the new dumps to extract new shader hashes
5. Update `[ShaderOverride.HorizonWalker1]` and `[ShaderOverride.HorizonWalker2]` in:
   - `gui_collect/backend/analysis/targeted_analysis.py`
   - `d3dx.ini` (this package)
   - `Core/HWMI/main.ini` (the runtime `[ShaderOverrideCharacterRoot]` and
     `[ShaderOverrideSkin]` hashes — these are 3DMigoto runtime overrides, different from
     the gui_collect analyse_options hashes but **must also be refreshed** for character
     mods to bind at runtime)

## What's NOT included

- **No KALMA mod**. The package's `Mods/Kalma-Default[BASIC]/Kalma-Default.ini` is a
  structural placeholder required by `validate_package.py`. It contains no functional
  character mod.
- **No test mod**. End-to-end validation is blocked on a fully-installed Steam client.