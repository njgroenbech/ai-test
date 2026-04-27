# Meta Template State

## Why This Folder Exists

This folder stores generated context used by the template workflow.

## What Goes Here

- machine-readable project context
- generated state files that scripts may refresh

## What Uses It

Scripts and AI adapters read this folder to understand the current project
configuration.

## How It Improves Quality

Generated context helps tools stay aligned without requiring each AI adapter to
duplicate the same configuration.

## Student Notes

You usually should not edit these files by hand. Prefer editing
`project.manifest.yaml` and rerunning the documented scripts.

## Related

- [Project manifest](../project.manifest.yaml)
- [Meta docs](../docs/meta/README.md)
- [Core scripts](../core/scripts/README.md)
