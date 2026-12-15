#!/usr/bin/env bash
# Publish to https://github.com/Cognitivephysics/groundminds-conditional-balance-v2
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
export GH_CONFIG_DIR="${GH_CONFIG_DIR:-$ROOT/.gh-config}"
mkdir -p "$GH_CONFIG_DIR"
chmod 700 "$GH_CONFIG_DIR"

ORG_REPO="Cognitivephysics/groundminds-conditional-balance-v2"
git remote set-url origin "https://github.com/${ORG_REPO}.git"

if ! gh auth status >/dev/null 2>&1; then
  echo "Opening GitHub login (device / browser)…"
  gh auth login -h github.com -p https -w
fi
gh auth status

if gh repo view "$ORG_REPO" >/dev/null 2>&1; then
  echo "Repo exists; pushing…"
  git push -u origin main
else
  gh repo create "$ORG_REPO" \
    --public --description "Machine-checked Conditional Balance (Lean 4 + Mathlib)" \
    --source=. --remote=origin --push
fi
git push origin v1.0.0-verified v1.0.1-verified 2>/dev/null || true
echo "Done: https://github.com/${ORG_REPO}"