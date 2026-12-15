# Publish `groundminds-conditional-balance-v2` on GitHub

**Owner:** [joemindfilms](https://github.com/joemindfilms)

## Quick publish

```bash
cd /Users/joelpena/Downloads/GROUNDMINDS_Conditional_Balance_V2
export GH_CONFIG_DIR="$PWD/.gh-config"
mkdir -p "$GH_CONFIG_DIR" && chmod 700 "$GH_CONFIG_DIR"
gh auth login   # once, if needed
gh repo create joemindfilms/groundminds-conditional-balance-v2 \
  --public --description "Machine-checked Conditional Balance (Lean 4 + Mathlib)" \
  --source=. --remote=origin --push
git push origin v1.0.0-verified v1.0.1-verified
```

If `~/.config` is not writable, always set `GH_CONFIG_DIR` as above.

## Browser fallback

1. https://github.com/new → owner **joemindfilms**, name `groundminds-conditional-balance-v2`, public, empty repo.
2. `git remote set-url origin https://github.com/joemindfilms/groundminds-conditional-balance-v2.git`
3. `git push -u origin main && git push origin v1.0.0-verified v1.0.1-verified`