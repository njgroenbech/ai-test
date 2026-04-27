# AI Workflow

This repo supports multiple AI tools without giving each tool a different
project process.

## Shared Rules

All AI tools should read `AGENTS.md` first. Tool-specific files such as
`CLAUDE.md`, `GEMINI.md`, `.claude/`, `.codex/`, and `.gemini/` should stay
thin.

## Working Pattern

1. Read `AGENTS.md`.
2. Read the relevant spec under `docs/specs/`.
3. Read stack notes under `stacks/custom/` if the task depends on technology.
4. Make the smallest clear change.
5. Run `scripts/verify`.
6. Report what changed and which checks ran.

## Good Prompt Shape

```text
Read AGENTS.md and docs/specs/my-feature/. Implement the smallest useful
version. Use existing scripts. Run scripts/verify before finishing.
```

## Skills

Reusable workflows live under `.agents/skills/`. Use a skill when it matches
the job instead of creating a one-off AI-only process.
