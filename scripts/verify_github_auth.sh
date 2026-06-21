#!/usr/bin/env bash
# Verify GitHub CLI auth and print token rotation instructions if needed.
set -euo pipefail

echo "=== GitHub Auth Verification ==="
echo

if ! command -v gh >/dev/null 2>&1; then
  echo "ERROR: GitHub CLI (gh) is not installed."
  exit 1
fi

if ! gh auth status -h github.com >/dev/null 2>&1; then
  echo "ERROR: Not logged in to GitHub."
  echo "Run: gh auth login --with-token"
  exit 1
fi

LOGIN=$(gh api user --jq .login)
echo "Active account: $LOGIN"
echo "API access: OK"

if gh repo view "${LOGIN}/9ball-opencv-tracker" --json name --jq .name >/dev/null 2>&1; then
  echo "Repo access (9ball-opencv-tracker): OK"
else
  echo "Repo access (9ball-opencv-tracker): FAILED"
fi

echo
echo "=== Token rotation (if your PAT was exposed in logs) ==="
echo "1. Create a new token: https://github.com/settings/tokens"
echo "   Required scope: repo"
echo "2. Update gh: echo YOUR_NEW_TOKEN | gh auth login --with-token"
echo "3. Revoke the old token at: https://github.com/settings/tokens"
echo "4. Re-run this script to confirm access."
