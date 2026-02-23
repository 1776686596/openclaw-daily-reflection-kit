#!/usr/bin/env bash
set -euo pipefail

# OpenClaw Daily Reflection Kit installer
# - Copies kit files into an existing OpenClaw workspace
# - Optionally configures nightly cron job

REPO_URL_DEFAULT="https://github.com/1776686596/openclaw-daily-reflection-kit"

usage() {
  cat <<'USAGE'
Usage:
  install.sh --workspace /root/.openclaw/workspace [--yes]

Options:
  --workspace <path>   OpenClaw workspace directory (required)
  --yes                Non-interactive defaults (still won't touch secrets)

This installer will:
  - Copy skills/daily-reflection → <workspace>/.openclaw/skills/daily-reflection
  - Copy scripts/* → <workspace>/scripts/
  - Copy MEMORY.md + memory/* templates if missing

It can optionally create an OpenClaw cron job for nightly reflection.
USAGE
}

WORKSPACE=""
YES=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace)
      WORKSPACE="$2"; shift 2;;
    --yes)
      YES=1; shift 1;;
    -h|--help)
      usage; exit 0;;
    *)
      echo "Unknown arg: $1" >&2
      usage; exit 2;;
  esac
done

if [[ -z "$WORKSPACE" ]]; then
  echo "--workspace is required" >&2
  usage
  exit 2
fi

if [[ ! -d "$WORKSPACE" ]]; then
  echo "Workspace not found: $WORKSPACE" >&2
  exit 2
fi

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$WORKSPACE/.openclaw/skills" "$WORKSPACE/scripts" "$WORKSPACE/memory"

# Copy skill
rm -rf "$WORKSPACE/.openclaw/skills/daily-reflection"
cp -a "$KIT_DIR/skills/daily-reflection" "$WORKSPACE/.openclaw/skills/"

# Copy scripts
cp -a "$KIT_DIR/scripts/"* "$WORKSPACE/scripts/" || true

# Copy memory scaffold if missing
if [[ ! -f "$WORKSPACE/MEMORY.md" ]]; then
  cp -a "$KIT_DIR/templates/MEMORY.md" "$WORKSPACE/MEMORY.md"
fi

for f in "$KIT_DIR/templates/memory/"*; do
  base="$(basename "$f")"
  if [[ ! -f "$WORKSPACE/memory/$base" ]]; then
    cp -a "$f" "$WORKSPACE/memory/$base"
  fi
done

echo "[OK] Installed daily-reflection kit into: $WORKSPACE"

echo
echo "Next steps:"
echo "1) Edit placeholders like <YOUR_FEISHU_OPEN_ID>"
echo "2) Ensure git remote + auth works (SSH recommended)"
echo "3) (Optional) Create nightly cron: openclaw cron add ... (see README)"
