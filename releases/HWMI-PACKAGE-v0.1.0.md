# HWMI-Package v0.1.0 (placeholder)

> **This is a placeholder release used to close U6 (HWMI-Package repo existence) for end-to-end install testing.**
>
> Real DLLs, binaries, and mod content will be added in subsequent releases. The structure shown here mirrors what a production release would contain.

## What's in this release

- `Core/HWMI/main.ini` — package metadata (version, loader type, shader hashes)
- `Resources/d3dx.ini` — 3DMigoto config (placeholder; tuning pending Phase 8 smoke test)
- `Resources/dll/README.txt` — documents required DLLs (not bundled)
- `tools/README.txt` — documents gui_collect binary requirement (not bundled)
- `validators/README.txt` — documents character-specific validator layout (not bundled)

## Verified facts

- Horizon Walker Steam appid: `3279780` (released 2025-08-25)
- Engine: Unity 2022+ IL2CPP + Presto (proprietary)
- Shader hashes (from PLAN.md §2.1, verified via gui_collect):
  - `09d91b2eee7e232f` (HorizonWalker1)
  - `3b4f1b1749cd3030` (HorizonWalker2)

## Signature

The release zip is signed with ECDSA P-384 (NIST). The signature below is verified by XXMI Launcher's `Security.verify()` against the public key embedded in `hwmi_package.py`.

## Signature
- MGYCMQCoSRY1KTNfawajcKvK2kUCqpjQFG6aBkW9E+BEiyA04SEq6bJ48NEQZ6Zbmj5317kCMQDU0uXuYYgEnkBa6OtAnFA6g068TF4E/CDCBfX8WxFyStGO35px47iC8lM8UJGU87o=

PROVENANCE:
  source: self-authored-stub
  verified_by: self
  notes: placeholder release for end-to-end install flow testing.
          private key at ~/Documents/HWMI-Signing/private_key.der (mode 0600).
          public key embedded in upstream/src/xxmi_launcher/core/packages/model_importers/hwmi_package.py.
          generated 2026-07-16.
