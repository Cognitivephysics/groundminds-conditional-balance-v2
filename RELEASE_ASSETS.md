# Release assets

This repository **is** the verified source tree (not a weights bundle). Reproducibility is by Git tag + Lean certificate.

| Tag | Contents |
|-----|----------|
| `v1.0.0-verified` | Lean proofs, Lake pins, PDF paper, comparator exercise, `verification_certificate.txt`, `RELEASE_RECORD.json` |

**SHA-256:** see `RELEASE_MANIFEST.json` (Lean source + PDF). Optional ZIP sidecar: `GROUNDMINDS_Conditional_Balance_V2_v1.0.0-verified.SHA256` in your Downloads if you built an archive locally.

**Replay:** `./scripts/verify.sh` → must print `RESULT: PASS`.