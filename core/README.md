# Core

## Why This Folder Exists

This folder contains template internals that should stay stack-neutral.

## What Goes Here

- shared script implementations
- shared prompt material
- internal helpers used by the public scripts

## What Uses It

Top-level scripts and AI adapters use `core/` to keep shared behavior in one
place.

## How It Improves Quality

Keeping internals in `core/` lets the public workflow stay small while shared
logic remains consistent.

## Student Notes

Most students should run commands from `scripts/`, not `core/scripts/`. Edit
`core/` only when changing the template workflow itself.

## Related

- [Scripts](../scripts/README.md): public command wrappers.
- [Core scripts](scripts/README.md): implementation behind the wrappers.
- [Core prompts](prompts/README.md): shared AI prompt material.
- [Project instructions](../AGENTS.md): shared repo policy.
