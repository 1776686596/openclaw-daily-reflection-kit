#!/usr/bin/env bash
set -euo pipefail

cd /root/.openclaw/workspace

# Skip if not a git repo
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "[nightly_backup] not a git repo, skipping" >&2
  exit 0
fi

# Configure identity if missing (safe defaults)
if ! git config user.email >/dev/null; then
  git config user.email "openclaw@localhost"
fi
if ! git config user.name >/dev/null; then
  git config user.name "openclaw"
fi

# Stage everything (full backup)
git add -A

# Commit only when there are changes
if git diff --cached --quiet; then
  echo "[nightly_backup] no changes to commit" >&2
else
  date_str=$(date +%F)
  git commit -m "nightly: ${date_str} backup"
fi

# Push if remote exists
if git remote | grep -qx "origin"; then
  git push origin HEAD
else
  echo "[nightly_backup] no origin remote, skipping push" >&2
fi
