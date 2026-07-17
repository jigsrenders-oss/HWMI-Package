Validator stubs for HWMI character mods.

Per asset-structure engram (eng_1784227934839_1391abbdb876):
  The base NSFW character is KALMA — validate_package.py (the game's own
  validator) requires Mods/Kalma-Default[BASIC]/Kalma-Default.ini, which
  is MISSING. validate_package.py also flags MISSING injection files at
  the game root: d3dx.ini, d3d11.dll, d3dcompiler_47.dll.

For v0.1.0 placeholder release, validators are not bundled. Real releases
will ship character-specific validators under Mods/<character>[<variant>]/
matching the game's validate_package.py expectations.

Skeleton-per-character note (eng_1784152583954_94c67f241b92):
  HW characters have DIFFERENT skeletons — one base NSFW mod does NOT work
  on all characters. Each character needs its own validator + skeleton map.

PROVENANCE:
  source: stub
  verified_by: self
  notes: directory only — no validators in stub release
