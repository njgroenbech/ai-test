# Stacks

## Why This Folder Exists

This folder holds stack guidance: notes about languages, frameworks, databases,
and cross-cutting technical choices.

## What Goes Here

- student-owned stack notes in `custom/`
- built-in stack examples such as Go/Gin, Django, React/Vite, and Flutter
- shared examples for concerns such as Postgres, Tailwind, Docker, PWA, and
  WebSockets

## What Uses It

Students and AI tools read this folder when a task depends on the chosen
technology. The default student workflow does not force any stack.

## How It Improves Quality

Stack notes make technical assumptions explicit. They help the team and AI tools
use the same commands, conventions, and quality expectations.

## Student Notes

Start with `stacks/custom/`. Treat the built-in stack folders as examples, not
requirements.

## Related

- [Custom stacks](custom/README.md): where students document their real stack.
- [Stack invention guide](../docs/meta/stack-invention.md): how to choose and
  document technologies.
- [Scripts](../scripts/README.md): where stack-specific commands should live.
- [Dev container](../.devcontainer/README.md): where stack-specific tools may be
  installed after the stack is chosen.
