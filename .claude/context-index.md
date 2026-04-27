# Student Template - Claude Context Index

Claude should act as a thin wrapper around the shared project workflow.

## Read Order

1. `AGENTS.md`
2. `README.md`
3. `project.manifest.yaml`
4. `docs/meta/setup-brief.md` if it exists
5. `docs/meta/next-steps.md` if it exists
6. relevant feature specs under `docs/specs/`
7. stack notes under `stacks/custom/`
8. `.agents/skills/` when a reusable workflow skill matches the task

## Preferred Commands

- `/setup`
- `/doctor`
- `/status`
- `/new-spec`
- `/verify`

Use direct prompting for most work. Do not add Claude-only wrappers when a
shared script or skill already covers the task.

Keep project-specific test, lint, and build commands in `scripts/test`,
`scripts/lint`, and `scripts/build` when the team adds them.
