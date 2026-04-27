# Example Studio Setup For A Godot Project

Use this file as a lightweight alternative to CCGS `CLAUDE.md` when applying the
workflow to an existing Codex/Godot project.

## Technology Stack

- Engine: Godot 4.x
- Language: GDScript unless the project already uses C#
- Version Control: Git
- Evidence: screenshots or video for visual changes

## Workflow

1. Use CCGS `project-stage-detect` to audit current docs and source state.
2. Use CCGS `setup-engine` to pin engine and language.
3. Use CCGS `prototype` only for throwaway mechanic validation.
4. Use Codex Godot implementation skills for production code.
5. Use CCGS `smoke-check` and `test-evidence-review` before final delivery.

## Do Not

- Do not install Claude hooks without explicit approval.
- Do not overwrite existing Godot `project.godot` settings during adoption.
- Do not treat prototype code as production code.
