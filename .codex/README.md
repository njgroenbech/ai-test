# Codex Adapter

## Why This Folder Exists

This folder contains Codex-specific adapter files.

## What Goes Here

- Codex configuration
- Codex context index
- optional read-only agent role definitions under `agents/`

## What Uses It

Codex reads this folder to understand local tool behavior and available helper
roles.

## How It Improves Quality

The adapter keeps Codex aligned with the same `AGENTS.md`, docs, and scripts
used by other AI tools.

## Student Notes

Keep project rules out of this folder unless they are truly Codex-specific.

## Related

- [Project instructions](../AGENTS.md): the shared rules Codex should follow.
- [Codex agents](agents/README.md): optional helper role definitions.
- [Shared skills](../.agents/skills/README.md): reusable workflows available
  across AI tools.
- [Scripts](../scripts/README.md): the repo command surface Codex should prefer.
