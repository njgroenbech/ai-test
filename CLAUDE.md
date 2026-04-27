@AGENTS.md

## Claude-Specific Notes

- Keep shared project rules in `AGENTS.md`.
- Keep Claude-only commands, prompts, and settings under `.claude/`.
- Keep the Claude layer thin. Prefer direct prompting unless a slash command
  clearly exposes a shared script workflow.
- Shared reusable workflow skills live under `.agents/skills/`.
- When a task depends on the chosen stack, read `project.manifest.yaml`,
  `docs/meta/setup-brief.md` (created by `scripts/setup`),
  `docs/meta/next-steps.md` (created by `scripts/setup`),
  the relevant spec under `docs/specs/`, and stack notes under `stacks/custom/`.
- Use `scripts/verify` as the default verification pass before review or commit
  preparation.
- Use `scripts/security-check` for security-sensitive changes.
