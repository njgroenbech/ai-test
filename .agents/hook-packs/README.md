# Optional Hook Packs

## Why This Folder Exists

This folder contains optional guardrail bundles for tools that support event
hooks or post-edit callbacks.

## What Goes Here

- one folder per hook-pack idea
- tool-neutral intent in each hook pack README
- optional adapter-specific examples only when useful

## What Uses It

Students and AI tool adapters may use these packs when a team wants reminders
for protected files, docs output, or verification.

## How It Improves Quality

Hooks can remind students to follow the shared process without hiding policy in
one AI tool. They are guardrails, not the source of truth.

## Student Notes

Use hook packs only when reminders are helpful. `AGENTS.md`, scripts, and CI
remain canonical.

## Related

- [Project instructions](../../AGENTS.md): the canonical policy layer that hook
  packs must not replace.
- [Scripts](../../scripts/README.md): the commands hooks should remind students
  to run.
- [Runbooks](../../docs/runbooks/README.md): the procedures hooks may point to
  after an edit.
- [Claude Code hooks](https://docs.anthropic.com/en/docs/claude-code/hooks-guide):
  official documentation for one tool-specific hook surface.
