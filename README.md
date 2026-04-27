# Codex Game Studios

Codex Game Studios adapts the excellent
[Donchitos/Claude-Code-Game-Studios](https://github.com/Donchitos/Claude-Code-Game-Studios)
workflow for Codex-style coding agents.

The goal is practical: keep the professional game studio workflow from CCGS
while translating Claude Code-specific concepts such as slash commands, hooks,
`Task`, and `AskUserQuestion` into a Codex-compatible, file-based workflow.

## What This Is

- A Codex skill: `skills/ccgs-game-studio/SKILL.md`
- A lightweight installer for `~/.codex/skills`
- A bridge for using CCGS workflows as reference material inside Codex
- A documented approach for Godot, Unity, and Unreal game production planning

## What This Is Not

- Not the original Claude Code Game Studios project.
- Not a replacement for Donchitos' Claude Code template.
- Not affiliated with or endorsed by Donchitos.
- Not an automatic game generator by itself. It is a production workflow adapter.

## Upstream Attribution

This project is inspired by and depends conceptually on:

> Donchitos, **Claude-Code-Game-Studios**  
> https://github.com/Donchitos/Claude-Code-Game-Studios

The upstream project is MIT licensed. See [NOTICE.md](NOTICE.md) and
[UPSTREAM.md](UPSTREAM.md).

## Install

Clone this repo, then run:

```bash
./scripts/install-codex-skill.sh
```

This installs the Codex adapter skill to:

```text
~/.codex/skills/ccgs-game-studio
```

Restart Codex after installing so the skill list refreshes.

## Optional: Clone The Upstream CCGS Reference

The adapter reads upstream CCGS files from:

```text
~/.agent-memory/imports/Claude-Code-Game-Studios
```

Fetch or refresh that local copy with:

```bash
./scripts/sync-upstream-ccgs.sh
```

## How To Use In Codex

Ask Codex for any of these:

```text
Use CCGS to start a new Godot game workflow.
Use /setup-engine godot 4.6 in the CCGS-adapted workflow.
Run a CCGS project-stage-detect audit on this game.
Use the CCGS prototype workflow for this combat mechanic.
```

Codex should then load `ccgs-game-studio` and read only the relevant upstream
skill files from the local CCGS clone.

## Recommended Game Pipeline

1. `/start` equivalent: detect project state and choose the next workflow.
2. `/setup-engine`: pin engine and language.
3. `/brainstorm` or existing concept import.
4. `/art-bible`, `/map-systems`, `/design-system`.
5. `/create-architecture`, ADRs, and control manifest.
6. `/prototype` for risky mechanics.
7. `/create-epics`, `/create-stories`, `/sprint-plan`.
8. `/dev-story` style implementation.
9. `/smoke-check`, `/test-evidence-review`, `/gate-check`.
10. Release and patch workflows as needed.

## Codex Compatibility Notes

CCGS is native to Claude Code. In Codex:

- `AskUserQuestion` becomes a concise direct question.
- Claude `Task` becomes local reasoning, unless the user explicitly requests
  Codex subagents.
- Claude hooks are not installed automatically.
- Codex sandbox, permissions, and editing rules always take priority.
- For Godot implementation, combine this adapter with existing Godot skills such
  as `godogen` and `godot-api`.

## Repository Layout

```text
skills/ccgs-game-studio/      Codex skill adapter
scripts/                      Install and upstream sync helpers
docs/                         Adapter design notes
examples/godot-project/       Minimal guidance for applying the workflow
NOTICE.md                     Upstream attribution
UPSTREAM.md                   Relationship to original CCGS
```

## License

MIT. See [LICENSE](LICENSE).

Original upstream project:
[Donchitos/Claude-Code-Game-Studios](https://github.com/Donchitos/Claude-Code-Game-Studios),
also MIT licensed.
