#!/bin/bash
# Puts this folder on github.com/Served-AI/SDK, the public documentation. Its .github and .gitignore live there alone.
# Usage: served-sdk-docs/scripts/deploy-to-github.sh "docs: what changed"
set -euo pipefail

docs="$(cd "$(dirname "$0")/.." && pwd)"
clone="$(mktemp -d)"
trap 'rm -rf "$clone"' EXIT

git clone --quiet https://github.com/Served-AI/SDK.git "$clone"
rsync -a --delete --exclude .git --exclude .github --exclude .gitignore "$docs/" "$clone/"
git -C "$clone" add -A
if git -C "$clone" diff --cached --quiet; then echo "Nothing new"; exit 0; fi
git -C "$clone" --no-pager diff --cached --stat
served git run -C "$clone" commit -m "$1"
served git run -C "$clone" push origin HEAD:main
