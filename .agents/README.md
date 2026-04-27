# Shared Agent Assets

## Why This Folder Exists

This folder holds AI workflow assets that are shared across tool adapters.

## What Goes Here

- reusable skills under `skills/`
- optional guardrail hook packs under `hook-packs/`

## What Uses It

Claude, Codex, Gemini, and students can read these files when a task needs a
repeatable AI workflow.

## How It Improves Quality

Shared agent assets keep AI behavior consistent across tools and reduce
duplicate instructions in adapter-specific folders.

## Student Notes

Keep shared AI workflow guidance here. Put project-wide rules in `AGENTS.md`
and stack-specific details in `stacks/custom/`.

## Related

- [Project instructions](../AGENTS.md): the shared rules every AI tool should
  follow.
- [Skills](skills/README.md): reusable workflows for repeated AI-assisted
  tasks.
- [Hook packs](hook-packs/README.md): optional guardrails for tools that support
  hooks or callbacks.
