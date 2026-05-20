#!/usr/bin/env bash
# One-shot script to push this folder to GitHub + enable Pages.
# Run from inside this folder: bash setup-github.sh
set -e

REPO_NAME="aie-singapore-2026-notes"
GH_USER="tuanbabb"    # change if your GitHub username is different

echo "▶ Step 1/5 — Clean any leftover .git folder from sandbox setup"
rm -rf .git

echo "▶ Step 2/5 — git init + initial commit"
git init -b main
git config user.email "tuanba@bravebits.vn"
git config user.name "Tony Bui"
git add .
git commit -m "MVP: AIE Singapore 2026 notes (6 talks, 16 tabs, 13 slides)

Tabs included:
- Brain (EN + VN) — Dr. Vivian Balakrishnan: Building a Second Brain
- Codex (EN + VN) — Thibault Sottiaux: Release Codex on Mobile
- Cursor (EN + VN) — Nick Miller: Software Factory
- Design (EN + VN + Walkthrough x 2) — Joshua Newton: Design is the Difference
- Adapt (EN + VN) — Sarah Hooker: Beyond Brute Force
- Design Systems (EN + VN + Walkthrough x 2) — Alex Lee: AI Needs Design Systems

Walkthrough tabs pair real slide screenshots with script excerpts."

echo "▶ Step 3/5 — Create GitHub repo + push (gh CLI required + auth)"
if ! command -v gh &> /dev/null; then
  echo "❌ gh CLI not installed. Install: brew install gh — then run: gh auth login"
  echo "   Or push manually:"
  echo "   1. Create repo at https://github.com/new (name: $REPO_NAME, public, no README)"
  echo "   2. git remote add origin git@github.com:$GH_USER/$REPO_NAME.git"
  echo "   3. git push -u origin main"
  exit 1
fi

gh repo create "$GH_USER/$REPO_NAME" \
  --public \
  --source=. \
  --description "AIE Singapore 2026 session notes — interactive HTML with 16 tabs covering 6 talks (EN + VN + slide walkthroughs)" \
  --push

echo "▶ Step 4/5 — Enable GitHub Pages (main branch, root)"
gh api -X POST "repos/$GH_USER/$REPO_NAME/pages" \
  -f "source[branch]=main" \
  -f "source[path]=/" \
  2>/dev/null || echo "   (Pages may already be enabled or need manual setup at Settings → Pages)"

echo "▶ Step 5/5 — Done!"
echo ""
echo "✅ Repo: https://github.com/$GH_USER/$REPO_NAME"
echo "✅ Live site (allow ~1 min for first deploy):"
echo "   https://$GH_USER.github.io/$REPO_NAME/"
echo ""
echo "Future updates: edit files, then run:"
echo "   git add . && git commit -m 'update' && git push"
