# Publish `groundminds-conditional-balance-v2` on GitHub

**Organization:** [Cognitivephysics](https://github.com/Cognitivephysics) (Cognitive Physics)  
**Repo:** `groundminds-conditional-balance-v2` — **not** the Friendship Bread repository.

## Quick publish

```bash
cd /Users/joelpena/Downloads/GROUNDMINDS_Conditional_Balance_V2
export GH_CONFIG_DIR="$PWD/.gh-config"
./scripts/publish_github.sh
```

You need **create-repo** permission on the Cognitivephysics org.

## Manual

```bash
export GH_CONFIG_DIR="$PWD/.gh-config"
gh auth login
gh repo create Cognitivephysics/groundminds-conditional-balance-v2 \
  --public --description "Machine-checked Conditional Balance (Lean 4 + Mathlib)" \
  --source=. --remote=origin --push
git push origin v1.0.0-verified v1.0.1-verified
```