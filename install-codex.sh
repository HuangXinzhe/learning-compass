#!/usr/bin/env bash
set -euo pipefail
if ! command -v codex >/dev/null 2>&1; then
  echo "Codex CLI is required. Install or update Codex, then run this script again." >&2
  exit 1
fi
marketplaces="$(codex plugin marketplace list --json)"
if ! printf '%s' "$marketplaces" | grep -Eq '"name"[[:space:]]*:[[:space:]]*"learning-compass"'; then
  codex plugin marketplace add HuangXinzhe/learning-compass --ref master
fi
plugins="$(codex plugin list)"
if ! printf '%s\n' "$plugins" | grep -Eq '^[[:space:]]*learning-compass@learning-compass[[:space:]]+installed'; then
  codex plugin add learning-compass@learning-compass
fi
echo "Learning Compass is installed. Restart Codex desktop to refresh its plugin menu."
