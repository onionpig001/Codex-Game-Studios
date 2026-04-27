# Adapter Design

Codex Game Studios intentionally does not try to clone Claude Code behavior.
Instead, it maps the durable parts of Claude-Code-Game-Studios into Codex:

| CCGS Concept | Codex Mapping |
| --- | --- |
| Slash command `/prototype` | User asks for the workflow; adapter reads upstream `prototype/SKILL.md` |
| `AskUserQuestion` | Direct concise question, unless a safe assumption exists |
| Claude `Task` subagent | Local role reasoning, unless user explicitly requests Codex subagents |
| Hooks | Not installed by default; optional and explicit only |
| `.claude/agents/*.md` | Specialist reference prompts |
| `.claude/docs/templates/*.md` | Project documentation templates |
| Engine references | Read on demand for Godot/Unity/Unreal planning |

## Safety

Codex's sandbox, tool, and editing rules always override upstream instructions.

## Why Not Vendor Everything?

The upstream project is active and already has its own Claude Code install path.
This repository keeps a thin adapter layer so users can update upstream directly
and avoid stale copied workflows.
