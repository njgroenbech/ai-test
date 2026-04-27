# Shared Skills

## Why This Folder Exists

This folder contains reusable AI workflows that can be used across Claude,
Codex, Gemini, and other assistants.

## What Goes Here

- one folder per reusable skill
- a `SKILL.md` file inside each skill folder
- optional references or assets that support that skill

Recommended shape:

```text
.agents/skills/my-skill/
├── SKILL.md
├── references/
├── assets/
└── agents/
```

## What Uses It

AI tools use these skills when a task matches a repeatable workflow, such as
verification or security review. Students can also read the skills to understand
how an AI assistant is expected to work.

## How It Improves Quality

Skills keep repeated AI workflows consistent. They reduce copy-pasted prompt
rules across tool-specific folders and help different assistants follow the same
project process.

## Student Notes

Use a skill when the workflow is reusable across projects or tools. Keep each
skill focused on one job. Stack-specific skills should support
`stacks/custom/` notes, not replace them.

## Related

- [Agent assets](../README.md): where shared AI assets live.
- [Verification skill](verification-loop/README.md): shared workflow for
  checking work.
- [Security review skill](security-review/README.md): shared workflow for
  security-sensitive work.
