# Spec Template

## Why This Folder Exists

This folder contains the template used when creating a new feature spec.

## What Goes Here

- template files for requirements, acceptance tests, responsible use, design,
  implementation slices, decisions, and glossary

## What Uses It

`scripts/new-spec` copies these files into `docs/specs/{feature-name}/`.

## How It Improves Quality

A consistent spec template helps students define work before implementing it.

## Student Notes

Start each feature with `contract.md`, `acceptance-tests.md`, and
`responsible-use.md`. These three are the minimum-viable spec.

The other five files — `technical-design.md`, `implementation-slices.md`,
`decisions.md`, `glossary.md`, and the spec's own `README.md` — earn their
place when the feature actually needs them. For a small feature, leaving
them as the unfilled stub or marking sections "N/A" is better than padding
them with filler text. Add real content when complexity (or a teammate's
question) makes the file useful.

## Related

- [Specs](../README.md): how feature specs are used.
- [Scripts](../../../scripts/README.md): includes `scripts/new-spec`.
- [Responsible use template](responsible-use.md): feature-level risk checklist.
