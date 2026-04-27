# Upstream Relationship

Original project:

https://github.com/Donchitos/Claude-Code-Game-Studios

## Why This Adapter Exists

Claude-Code-Game-Studios is built around Claude Code:

- Slash commands
- Claude Code skills
- Claude Code hooks
- Claude `Task` delegation
- `AskUserQuestion`
- `.claude/settings.json`

Codex agents use different tool contracts, sandbox rules, and skill loading
semantics. This project adds a compatibility layer so Codex can use the CCGS
workflow without pretending Claude-specific mechanics exist.

## Adaptation Strategy

The adapter:

- Keeps the upstream repository as a local reference clone.
- Uses upstream `SKILL.md` files as phase-specific guidance.
- Translates Claude-only tool calls into Codex-compatible behavior.
- Avoids installing upstream hooks unless a user explicitly requests that.
- Preserves Codex safety rules and local project conventions.

## Updating Upstream

Run:

```bash
./scripts/sync-upstream-ccgs.sh
```

Default local clone path:

```text
~/.agent-memory/imports/Claude-Code-Game-Studios
```
