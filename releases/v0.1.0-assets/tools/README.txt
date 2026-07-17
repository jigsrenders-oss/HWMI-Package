gui_collect binary goes here.

HWMI-Package ships gui_collect.exe (3DMigoto companion tool) for runtime
GPU buffer dumping. After HorizonWalker.exe is running under Wine/Proton,
the launcher's collect_assets.sh (Phase 7) invokes:

    wine gui_collect.exe <pid>

Output: VB/IB .txt + texture dumps → ~/.local/share/hwmi/dumps/

For the v0.1.0 placeholder release, this directory is intentionally empty.
Asset collection workflow (Phase 7) will not function until real gui_collect
binary is added to a future release.

Source: bundled with 3Dmigoto — https://github.com/bo3b/3Dmigoto
License: per 3Dmigoto's terms

PROVENANCE:
  source: stub
  verified_by: self
  notes: directory only — no binaries in stub release
