# Gemini Project Instructions

Use `AGENTS.md` as the canonical shared project instructions for this
repository.

## Gemini-Specific Notes

- Keep Gemini CLI configuration in `.gemini/settings.json`.
- Do not duplicate shared project rules here unless Gemini requires a local
  shim.
- Shared reusable workflow skills live under `.agents/skills/`.
- When a task depends on the chosen stack, read `project.manifest.yaml`,
  `docs/meta/setup-brief.md` (created by `scripts/setup`),
  `docs/meta/next-steps.md` (created by `scripts/setup`),
  the relevant spec under `docs/specs/`, and stack notes under `stacks/custom/`.
- Use `scripts/verify` as the default verification pass before review or commit
  preparation.
- Use `scripts/security-check` for security-sensitive changes.
