# Claude Commands

## Why This Folder Exists

This folder exposes a small set of Claude slash-command workflows.

## What Goes Here

- command files that call shared scripts such as `scripts/verify`
- short instructions that point back to `AGENTS.md` and shared skills

## What Uses It

Claude uses these files when a student invokes a matching slash command.

## How It Improves Quality

The commands make common work discoverable while keeping the real workflow in
scripts and shared docs.

## Student Notes

Do not create a Claude command for every task. Prefer direct prompting when the
shared scripts already cover the job.

## Related

- [Claude adapter](../README.md): explains why this folder exists.
- [Project instructions](../../AGENTS.md): the shared rules commands should
  point back to.
- [Scripts](../../scripts/README.md): the commands Claude wrappers should call.
- [Verification skill](../../.agents/skills/verification-loop/README.md): the
  shared AI workflow for checking work.
