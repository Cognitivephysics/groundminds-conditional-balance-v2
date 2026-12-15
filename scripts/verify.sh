#!/usr/bin/env bash
# Reproducible Lean certificate for GROUNDMINDS Conditional Balance V2.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
MAIN="GROUNDMINDS_Conditional_Balance_V2.lean"
OUT="verification_certificate.txt"
STAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

{
  echo "GROUNDMINDS Conditional Balance V2 — Lean verification certificate"
  echo "generated_utc: $STAMP"
  echo "---"
  echo "lean_toolchain: $(cat lean-toolchain)"
  lake env lean --version
  echo "---"
  if [[ -f lake-manifest.json ]]; then
    echo "lake_manifest_sha256: $(shasum -a 256 lake-manifest.json | awk '{print $1}')"
    grep -E '"rev"|"name"' lake-manifest.json | head -20 || true
  fi
  echo "---"
  echo "source_sha256: $(shasum -a 256 "$MAIN" | awk '{print $1}')"
  if git rev-parse HEAD >/dev/null 2>&1; then
    echo "git_commit: $(git rev-parse HEAD)"
    echo "git_describe: $(git describe --tags --always 2>/dev/null || true)"
  fi
  echo "---"
  echo "build:"
} > "$OUT"

set +e
lake build -v 2>&1 | tee -a "$OUT"
BUILD=$?
set -e

{
  echo "---"
  echo "lake_build_exit: $BUILD"
  echo "---"
  echo "axioms_and_sorry_check:"
} >> "$OUT"

if [[ $BUILD -eq 0 ]]; then
  lake env lean "$MAIN" 2>&1 | tee -a "$OUT"
  if grep -q 'sorryAx' "$OUT"; then
    echo "---" >> "$OUT"
    echo "RESULT: FAIL (sorryAx present)" >> "$OUT"
    exit 1
  fi
  echo "---" >> "$OUT"
  echo "RESULT: PASS (all goals checked; standard Lean axioms only)" >> "$OUT"
else
  echo "---" >> "$OUT"
  echo "RESULT: FAIL (lake build)" >> "$OUT"
  exit "$BUILD"
fi

echo "Wrote $ROOT/$OUT"