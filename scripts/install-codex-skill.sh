#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="${CODEX_HOME:-$HOME/.codex}/skills/ccgs-game-studio"

mkdir -p "$(dirname "$DEST")"

if [[ -e "$DEST" ]]; then
	echo "Destination already exists: $DEST" >&2
	echo "Remove it first or install manually if you want to replace it." >&2
	exit 1
fi

rsync -a "$ROOT/skills/ccgs-game-studio/" "$DEST/"

echo "Installed ccgs-game-studio skill to $DEST"
echo "Restart Codex to pick up new skills."
