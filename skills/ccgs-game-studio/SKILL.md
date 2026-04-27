---
name: ccgs-game-studio
description: Use Donchitos/Claude-Code-Game-Studios workflows inside Codex for end-to-end game development: onboarding, engine setup, design docs, art bible, architecture, prototypes, epics/stories, implementation gates, QA, release checks, and Godot/Unity/Unreal specialist guidance. Trigger when the user mentions Claude-Code-Game-Studios, CCGS, Codex Game Studios, game-studio skills, slash commands like /start or /prototype, or asks for a structured professional game production pipeline.
metadata:
  short-description: Adapt Claude-Code-Game-Studios workflows for Codex
---

# CCGS Game Studio Adapter

This skill adapts Donchitos/Claude-Code-Game-Studios for Codex.

Default upstream clone path:

`/Users/fuweimin/.agent-memory/imports/Claude-Code-Game-Studios`

Portable upstream clone path:

`$HOME/.agent-memory/imports/Claude-Code-Game-Studios`

Use the upstream repo's `.claude/skills/<skill-name>/SKILL.md`,
`.claude/agents/*.md`, `.claude/docs/templates/`, `.claude/rules/`, and
`docs/engine-reference/` as reference material. Load only the specific files
needed for the current request.

## Compatibility Rules

- CCGS is built for Claude Code. Do not assume Claude hooks, slash commands,
  `Task`, `AskUserQuestion`, or Claude subagent settings run inside Codex.
- Translate `AskUserQuestion` into a short direct question in Codex Default mode,
  unless a reasonable assumption is safe.
- Translate `Task` or named CCGS agents into local role-based reasoning. Use
  Codex `spawn_agent` only if the user explicitly asks for subagents or parallel
  agent work.
- Ignore Claude `allowed-tools`; follow Codex tool, sandbox, and editing rules.
- Never install CCGS hooks into an existing project unless the user explicitly
  asks, because hooks can change command behavior.
- Prefer existing Codex engine skills for actual implementation when available.
  For Godot, combine this adapter with `godogen` and `godot-api`.

## Common Skill Map

- Onboarding: `.claude/skills/start/SKILL.md`
- Existing project audit: `.claude/skills/project-stage-detect/SKILL.md`,
  `.claude/skills/adopt/SKILL.md`
- Engine setup: `.claude/skills/setup-engine/SKILL.md`
- Concept/design: `.claude/skills/brainstorm/SKILL.md`,
  `.claude/skills/art-bible/SKILL.md`,
  `.claude/skills/map-systems/SKILL.md`,
  `.claude/skills/design-system/SKILL.md`
- Architecture: `.claude/skills/create-architecture/SKILL.md`,
  `.claude/skills/architecture-decision/SKILL.md`,
  `.claude/skills/create-control-manifest/SKILL.md`,
  `.claude/skills/architecture-review/SKILL.md`
- UX/art/assets: `.claude/skills/ux-design/SKILL.md`,
  `.claude/skills/ux-review/SKILL.md`,
  `.claude/skills/asset-spec/SKILL.md`,
  `.claude/skills/asset-audit/SKILL.md`
- Prototype/implementation: `.claude/skills/prototype/SKILL.md`,
  `.claude/skills/create-epics/SKILL.md`,
  `.claude/skills/create-stories/SKILL.md`,
  `.claude/skills/sprint-plan/SKILL.md`,
  `.claude/skills/dev-story/SKILL.md`,
  `.claude/skills/story-done/SKILL.md`
- QA/review: `.claude/skills/code-review/SKILL.md`,
  `.claude/skills/smoke-check/SKILL.md`,
  `.claude/skills/qa-plan/SKILL.md`,
  `.claude/skills/test-evidence-review/SKILL.md`,
  `.claude/skills/gate-check/SKILL.md`
- Team workflows: `.claude/skills/team-combat/SKILL.md`,
  `.claude/skills/team-ui/SKILL.md`,
  `.claude/skills/team-level/SKILL.md`,
  `.claude/skills/team-qa/SKILL.md`,
  `.claude/skills/team-polish/SKILL.md`,
  `.claude/skills/team-release/SKILL.md`

## Recommended Codex Flow For A New Game

1. Read the relevant upstream CCGS skill files for the phase.
2. Create project-local durable docs:
   - `CLAUDE.md` or `STUDIO.md` for production rules.
   - `design/gdd/game-concept.md`
   - `design/art/art-bible.md`
   - `docs/architecture/architecture.md`
   - `production/epics/*.md`
   - `production/stories/*.md`
   - `production/review-mode.txt`
3. Use engine-native workflows to implement playable slices.
4. Run CCGS-style gates manually:
   - concept/design review
   - architecture review
   - story readiness
   - smoke check
   - evidence review
5. Record durable session memory when available.

## Applying CCGS To Existing Projects

1. Use `project-stage-detect` and `adopt` as an audit, not as a destructive
   migration.
2. Keep existing project files and local planning documents.
3. Add missing CCGS docs only when useful.
4. Do not overwrite project settings, assets, hooks, or CI without explicit
   approval.
5. Use screenshots, videos, tests, or build artifacts as final evidence.

## When The User Uses A Slash Command

If the user writes `/prototype`, `/setup-engine`, `/dev-story`, etc., find the
matching CCGS skill file in the source repo and execute the workflow in Codex
terms. State briefly that this is the CCGS-adapted version.

## If Upstream Is Missing

If the upstream clone does not exist, ask the user to run:

```bash
scripts/sync-upstream-ccgs.sh
```

or clone:

```bash
git clone https://github.com/Donchitos/Claude-Code-Game-Studios.git \
  "$HOME/.agent-memory/imports/Claude-Code-Game-Studios"
```
