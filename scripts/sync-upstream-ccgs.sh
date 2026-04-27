#!/usr/bin/env bash
set -euo pipefail

DEST="${CCGS_UPSTREAM_DIR:-$HOME/.agent-memory/imports/Claude-Code-Game-Studios}"
REPO="${CCGS_UPSTREAM_REPO:-https://github.com/Donchitos/Claude-Code-Game-Studios.git}"

mkdir -p "$(dirname "$DEST")"

if [[ -d "$DEST/.git" ]]; then
	echo "Updating upstream CCGS clone at $DEST"
	git -C "$DEST" pull --ff-only
else
	echo "Cloning upstream CCGS into $DEST"
	git clone "$REPO" "$DEST"
fi

echo "Upstream CCGS ready: $DEST"
