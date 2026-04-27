---
name: verification-loop
description: Run the shared verification workflow before calling work done. Use after implementation, before review, and before preparing a commit or PR.
---

# Verification Loop

Use the repository's shared verification flow instead of inventing a different
checklist in each AI tool.

## When To Use

- after a feature or bug fix
- before asking for review
- before preparing a commit or pull request
- after changing project scripts, CI, docs, or stack notes

## Canonical Workflow

1. Read `AGENTS.md`, the relevant spec, and any stack notes under
   `stacks/custom/`.
2. Run `scripts/verify` for the full baseline verification pass.
3. If the task is security-sensitive, confirm `scripts/security-check` passes.
4. If CI defines additional setup for the chosen stack, treat CI as the source
   of truth and keep local scripts aligned.
5. Report failures with the exact command and failing scope.

## Verification Policy

- Prefer `scripts/verify` over ad hoc per-language commands.
- Project-specific checks belong in executable scripts:
  - `scripts/test`
  - `scripts/lint`
  - `scripts/build`
- GitHub Actions should call those scripts instead of duplicating command logic.
- If a feature affects privacy, accessibility, security, or AI use, verify that
  `responsible-use.md` is still aligned.

## Output

Report:

- whether verification passed
- the commands that were run
- any skipped optional checks
- the highest-signal failures first
