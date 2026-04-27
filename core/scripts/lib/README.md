# Script Helpers

## Why This Folder Exists

This folder contains helper functions used by scripts in `core/scripts/`.

## What Goes Here

- shared shell functions
- validation helpers
- generated-state helpers

## What Uses It

Core scripts source these files when they need shared behavior.

## How It Improves Quality

Helpers reduce duplication between scripts while keeping the public commands in
`scripts/` simple.

## Student Notes

Most students should not edit this folder. If a public command needs to change,
start by reading the wrapper in `scripts/` and the matching file in
`core/scripts/`.

## Related

- [Core scripts](../README.md)
- [Public scripts](../../../scripts/README.md)
- [Project manifest](../../../project.manifest.yaml)
