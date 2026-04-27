# Stack Invention

This slim template does not force a stack. Students choose technologies and
document the choice.

## Where Stack Notes Live

Use:

```text
stacks/custom/
```

Create one folder per stack choice or major project area.

Example:

```text
stacks/custom/react-flask-sqlite/
```

## What To Document

Include:

- language
- framework
- database or storage
- how to run locally
- how to test
- how to build
- security concerns
- deployment notes

## How Scripts Connect

After choosing a stack, add scripts:

```bash
scripts/test
scripts/lint
scripts/build
```

Keep stack-specific commands inside those scripts. `scripts/verify` and GitHub
Actions will call them when they are executable.

## Keep It Small

Choose the simplest stack that can prove the project idea. Add complexity only
when the project actually needs it.
