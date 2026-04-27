# Core Scripts

## Why This Folder Exists

This folder contains the implementation behind the public scripts in `scripts/`.

## What Goes Here

- script logic shared by the template
- helper scripts used by the public wrappers
- internal utilities that students normally do not call directly

## What Uses It

The top-level scripts call into this folder. CI and students should usually use
the wrappers under `scripts/`.

## How It Improves Quality

Keeping implementation here lets the public script names stay small and stable
while the internal logic can remain organized.

## Student Notes

Run commands from `scripts/`, not from `core/scripts/`, unless you are changing
the template itself.

## Related

- [Public scripts](../../scripts/README.md)
- [Script helpers](lib/README.md)
- [Schemas](../../schemas/README.md)
