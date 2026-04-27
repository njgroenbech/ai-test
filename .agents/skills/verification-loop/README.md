# Verification Loop Skill

## Why This Folder Exists

This folder contains the shared AI workflow for verifying work before it is
considered done.

## What Goes Here

- `SKILL.md` with verification steps and reporting expectations

## What Uses It

AI tools use this skill after implementation, review, or workflow changes.

## How It Improves Quality

It keeps verification consistent across local work, AI-assisted work, and CI.

## Student Notes

The main command is still `scripts/verify`. This skill tells AI tools how to use
that command well.

## Related

- [Skills](../README.md): overview of reusable AI workflows.
- [Scripts](../../../scripts/README.md): the command surface used for
  verification.
- [CI/CD runbook](../../../docs/runbooks/ci-cd.md): how verification runs in
  GitHub Actions.
