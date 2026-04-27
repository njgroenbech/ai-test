# Student Template - Codex Context Index

Codex should use the shared project workflow rather than a Codex-only policy
layer.

## Read Order

1. `AGENTS.md`
2. `README.md`
3. `project.manifest.yaml`
4. `docs/meta/setup-brief.md` if it exists
5. `docs/meta/next-steps.md` if it exists
6. relevant feature specs under `docs/specs/`
7. stack notes under `stacks/custom/`
8. `.agents/skills/` when a reusable workflow skill matches the task

## Preferred Entry Points

- `scripts/setup`
- `scripts/doctor`
- `scripts/status`
- `scripts/new-spec`
- `scripts/security-check`
- `scripts/verify`

## Local Codex Roles

- `.codex/agents/explorer.toml`
- `.codex/agents/reviewer.toml`
- `.codex/agents/docs-researcher.toml`

Keep project-specific test, lint, and build commands in `scripts/test`,
`scripts/lint`, and `scripts/build` when the team adds them.
