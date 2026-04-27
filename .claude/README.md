# Claude Adapter

## Why This Folder Exists

This folder contains Claude-specific adapter files.

## What Goes Here

- lightweight command shims under `commands/`
- optional Claude-only agent notes if a course or project adds them
- context index files that point Claude back to the shared workflow

## What Uses It

Claude reads this folder when running inside Claude-aware tooling.

## How It Improves Quality

Keeping Claude-specific files thin prevents the project from having different
rules for different AI tools.

## Student Notes

Put shared rules in `AGENTS.md`, not here. Add Claude-specific files only when
Claude genuinely needs a local adapter.

## Related

- [Project instructions](../AGENTS.md): the shared rules Claude should follow.
- [Claude commands](commands/README.md): the small command surface exposed for
  Claude users.
- [Shared skills](../.agents/skills/README.md): reusable workflows Claude can
  read when a task matches.
- [Claude Code hooks](https://docs.anthropic.com/en/docs/claude-code/hooks-guide):
  official docs for optional hook behavior.
