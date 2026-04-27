#!/usr/bin/env bash
set -euo pipefail

UPSTREAM="${CCGS_UPSTREAM_DIR:-$HOME/.agent-memory/imports/Claude-Code-Game-Studios}"
SKILLS="$UPSTREAM/.claude/skills"

if [[ ! -d "$SKILLS" ]]; then
	echo "Missing upstream skills directory: $SKILLS" >&2
	echo "Run scripts/sync-upstream-ccgs.sh first." >&2
	exit 1
fi

find "$SKILLS" -mindepth 2 -maxdepth 2 -name SKILL.md -print |
	sort |
	while read -r file; do
		name="$(basename "$(dirname "$file")")"
		desc="$(awk -F': ' '/^description:/ {print $2; exit}' "$file" | sed 's/^"//; s/"$//')"
		printf "%-28s %s\n" "$name" "$desc"
	done
