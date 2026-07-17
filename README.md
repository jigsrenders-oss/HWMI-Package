# HWMI-Package

> **Local staging repo** for the HWMI-Launcher fork. Mirrors what a real `HWMI-Package`
> release at https://github.com/jigsrenders-oss/HWMI-Package will look like. Real content
> for v0.2.0; placeholder-only for v0.1.0.

PROVENANCE:
  source: self-authored-stub
  verified_by: self
  notes: Stub created 2026-07-16 to close U6 (HWMI-Package repo existence).
          v0.1.0 ships empty placeholders. v0.2.0 ships real content:
          - 3DMigoto binaries (d3d11.dll, d3dcompiler_47.dll, 3DMigoto Loader.exe)
          - Full HWMI mod engine (Core/HWMI/ + Core/Debugger/)
          - HW-patched gui_collect Python tool (tools/gui_collect/)
          - Validator-required Mods/Kalma-Default[BASIC]/Kalma-Default.ini placeholder
          - Hunting config (Mods/Hunting.ini)
          Hash caveat: 4 shader hashes from Sept 2025 HW build; may need refresh post-patch.

## Contents

```
HWMI-Package/
├── README.md                                  (this file)
└── releases/
    ├── HWMI-PACKAGE-v0.1.0.zip                (signed placeholder, 4.6 KB)
    ├── HWMI-PACKAGE-v0.1.0.md                 (release notes with signature)
    ├── HWMI-PACKAGE-v0.2.0.zip                (signed real release, 5.3 MB)
    ├── HWMI-PACKAGE-v0.2.0.md                 (release notes with signature)
    ├── v0.1.0-assets/                         (placeholder source tree)
    └── v0.2.0-assets/                         (real source tree, 16 MB uncompressed)
```

## v0.2.0 — what changed

| Component | v0.1.0 | v0.2.0 |
|---|---|---|
| `d3d11.dll` (3DMigoto) | README.txt placeholder | real (2.9 MB) |
| `d3dcompiler_47.dll` | README.txt placeholder | real (4.9 MB) |
| `Core/HWMI/main.ini` | 634 B stub | real (12 KB, version 1.02) |
| `Core/HWMI/{d3dx_patch,BatchedPose,BatchedPose_SRMI,help}.ini` | missing | real |
| `Core/HWMI/{Fonts,Notifications,Shaders}/` | missing | real |
| `Core/Debugger/` | missing | real |
| `Mods/Kalma-Default[BASIC]/Kalma-Default.ini` | README.txt | structural placeholder (validator requires file) |
| `d3dx.ini` HW shader overrides | missing | added (gui_collect analyse_options format) |
| `tools/gui_collect/` | README.txt placeholder | real Python source (3.2 MB) |
| `tools/README.md` | missing | real (HW usage + hash refresh procedure) |

`validate_package.py` passes against this package (exit 0).

## Pushing to GitHub

When ready to publish (deferred per session-state §10):

```bash
cd stubs/HWMI-Package
git init -b main
git add .
git commit -m "HWMI-Package v0.2.0 (real release)"
gh repo create jigsrenders-oss/HWMI-Package --public --source=. --remote=origin --push

# Release v0.2.0 (the real one)
gh release create v0.2.0 \
  --title "HWMI-Package v0.2.0" \
  --notes-file releases/HWMI-PACKAGE-v0.2.0.md \
  releases/HWMI-PACKAGE-v0.2.0.zip

# (Optional) Release v0.1.0 first for backwards compat with anyone who installed it
gh release create v0.1.0 \
  --title "HWMI-Package v0.1.0 (placeholder)" \
  --notes-file releases/HWMI-PACKAGE-v0.1.0.md \
  releases/HWMI-PACKAGE-v0.1.0.zip
```

## Signing

Private key: `~/Documents/HWMI-Signing/private_key.der` (mode 0600, generated 2026-07-16).
Public key: embedded in `upstream/src/xxmi_launcher/core/packages/model_importers/hwmi_package.py`
as `_HWMI_SIGNATURE_PUBLIC_KEY` (verified to match private_key.der's derived public key).
Signing helper: `scripts/hwmi_sign.py` (modes: `--generate`, `--sign PATH`).

To sign a new release (run ONCE — ECDSA signatures are non-deterministic so re-signing
produces a different but still-valid signature):

```bash
python3 scripts/hwmi_sign.py --sign stubs/HWMI-Package/releases/HWMI-PACKAGE-vX.Y.Z.zip
# Copy the printed signature into the release notes under '## Signature'
```

End-to-end signature verification (zip bytes + b64 sig + public key) passes for v0.2.0.