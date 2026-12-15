# GROUNDMINDS Conditional Balance V2

**Cognitive Physics** verified mathematics — published under the [**Cognitivephysics**](https://github.com/Cognitivephysics) GitHub organization as its **own** repository (not inside Friendship Bread).

Self-contained, machine-checked finite-probability note: cardinality compression (MR14), relative entropy and conditional balance (MR15), score dynamics (MR16), and the finite hypothesis-space certificate `finite_balance_certificate`.

| Artifact | Role |
|----------|------|
| **`Conditional_Balance_Verified.pdf`** | Standalone paper (6 pages) for readers |
| **`GROUNDMINDS_Conditional_Balance_V2.lean`** | Machine-checked proofs (certificate source) |
| **`Paper1_Conditional_Balance.md`** | Short theorem outline (optional) |

## Roles

| Tool | Role |
|------|------|
| **Cursor** | Draft and refactor proofs and lemmas |
| **Lean + Mathlib** | Independent typechecker (this is the certificate) |

`Paper1_Comparator_Challenge.txt` is the comparator exercise (intentional `sorry` holes). The certificate target is **`GROUNDMINDS_Conditional_Balance_V2.lean`** (no `sorry`).

## Prerequisites

- [elan](https://github.com/leanprover/elan): `curl https://elan.lean-lang.org/elan-init.sh -sSf | sh`
- **Disk:** Mathlib cache can need several GB; free space before first `lake build`.

## Verify (certificate)

```bash
cd "$(dirname "$0")"
chmod +x scripts/verify.sh
./scripts/verify.sh
```

On success, open **`verification_certificate.txt`**: Lean version, source hash, `lake build` log, and `#print axioms` for every exported theorem.

There is no separate “Lean Inc.” seal file; a passing run with **exit code 0**, **no `sorryAx`**, and only the usual axioms (`propext`, `Classical.choice`, `Quot.sound`, plus Mathlib’s analytic layer) is the reproducible certificate. Commit `lake-manifest.json` and `lean-toolchain` with the log so anyone can replay.

## One-off commands

```bash
lake update          # pin Mathlib (after toolchain change)
lake exe cache get   # optional: download Mathlib binary cache
lake build
lake env lean GROUNDMINDS_Conditional_Balance_V2.lean
```

## Repository

Standalone project under **Cognitive Physics** (`Cognitivephysics/groundminds-conditional-balance-v2`) — separate repo from Friendship Bread.

```bash
git clone https://github.com/Cognitivephysics/groundminds-conditional-balance-v2.git
cd groundminds-conditional-balance-v2
./scripts/verify.sh
```

Releases: **`v1.0.1-verified`** (paper + pins); proofs unchanged since **`v1.0.0-verified`**. See [`RELEASE_MANIFEST.json`](RELEASE_MANIFEST.json). Do not commit `.lake/` (see `.gitignore`).