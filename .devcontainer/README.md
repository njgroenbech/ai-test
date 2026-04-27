# Dev Container

## Why This Folder Exists

This folder defines a small VS Code Dev Container for the student template.

## What Goes Here

- `devcontainer.json` for VS Code Dev Containers
- `Dockerfile` for the baseline development image
- notes about extending the container after a stack is chosen

## What Uses It

VS Code uses this folder when students run `Dev Containers: Reopen in
Container`.

## How It Improves Quality

A dev container gives students a consistent baseline environment without forcing
one application stack.

## Student Notes

The default container includes baseline tools such as bash, git, curl, make, and
Ruby. Add Node, Python, Go, Java, Flutter, or database tools only after the team
chooses a stack.

## Related

- [Dev container runbook](../docs/runbooks/devcontainer.md): step-by-step local
  usage.
- [Scripts](../scripts/README.md): commands to run inside the container.
- [Stack notes](../stacks/custom/README.md): where to document stack tools added
  to the container.
- [VS Code Dev Containers docs](https://code.visualstudio.com/docs/devcontainers/containers):
  official documentation.
