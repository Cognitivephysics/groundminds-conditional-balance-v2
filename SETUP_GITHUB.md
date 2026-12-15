# Publish `groundminds-conditional-balance-v2` on GitHub

## Why push failed

1. **`Repository not found`** — the repo does not exist on GitHub yet (you must create it once, then push).
2. **`mkdir …/.config/gh: permission denied`** — on this Mac, `~/.config` is owned by **root**, so `gh` cannot store credentials after device login.

## Fix `gh` (recommended)

In Terminal:

```bash
sudo chown -R "$(whoami)" ~/.config
chmod 700 ~/.config
gh auth login
# GitHub.com → HTTPS → Login with browser (device code)
gh auth status
```

## Create the repo and push

From this directory:

```bash
cd /Users/joelpena/Downloads/GROUNDMINDS_Conditional_Balance_V2

# Create under Cognitivephysics org (you need org create-repo permission)
gh repo create Cognitivephysics/groundminds-conditional-balance-v2 \
  --public --description "Machine-checked Conditional Balance (Lean 4 + Mathlib)" \
  --source=. --remote=origin --push

# Tags (if not pushed by create)
git push origin v1.0.0-verified v1.0.1-verified
```

If the org name is wrong or you lack permission, create under your user instead:

```bash
gh repo create groundminds-conditional-balance-v2 --public --source=. --remote=origin --push
# Then update RELEASE_MANIFEST.json repository URL to match.
```

## Without `gh` (browser only)

1. Open https://github.com/new (or New repo under **Cognitivephysics**).
2. Name: `groundminds-conditional-balance-v2`, public, **no** README/license (empty).
3. Then:

```bash
cd /Users/joelpena/Downloads/GROUNDMINDS_Conditional_Balance_V2
git push -u origin main
git push origin v1.0.0-verified v1.0.1-verified
```

Use a **Personal Access Token** as the password if Git asks (HTTPS).