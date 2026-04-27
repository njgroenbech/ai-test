# Post-Edit Quality Reminder Hook Pack

## Why This Folder Exists

This folder describes optional reminders to run verification after meaningful
edits.

## What Goes Here

- reminder behavior ideas after code, docs, script, stack, or CI changes
- optional tool-specific hook examples if needed

## What Uses It

AI tool adapters may use this pack when a team wants lightweight reminders after
edits.

## How It Improves Quality

Post-edit reminders reduce the chance that students forget `scripts/verify`
before review.

## Student Notes

Warn after edits, but keep the actual verification logic in `scripts/verify`.

## Related

- [Hook packs](../README.md): overview of optional guardrail bundles.
- [Scripts](../../../scripts/README.md): includes `scripts/verify`.
- [Verification skill](../../skills/verification-loop/README.md): AI workflow
  for reporting checks.
