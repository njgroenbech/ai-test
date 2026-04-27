# Gemini Adapter

## Why This Folder Exists

This folder contains Gemini-specific adapter files.

## What Goes Here

- Gemini settings
- Gemini context index files

## What Uses It

Gemini tooling reads this folder when working in the repository.

## How It Improves Quality

The adapter keeps Gemini pointed at the same shared workflow as Claude and
Codex.

## Student Notes

Put shared project rules in `AGENTS.md`. Use this folder only for Gemini-specific
configuration.

## Related

- [Project instructions](../AGENTS.md): the shared rules Gemini should follow.
- [Shared skills](../.agents/skills/README.md): reusable workflows that also
  apply to Gemini.
- [Docs](../docs/README.md): project knowledge Gemini should inspect.
- [Scripts](../scripts/README.md): the shared command surface.
