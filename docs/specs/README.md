# Specs

## Why This Folder Exists

Specs define what the team intends to build before implementation starts.

## What Goes Here

Each feature gets its own folder:

```text
docs/specs/my-feature/
```

Create one with:

```bash
scripts/new-spec my-feature
```

## What Uses It

Students, reviewers, and AI tools use specs to understand requirements,
acceptance tests, technical design, and responsible-use concerns.

## How It Improves Quality

Specs reduce vague work. They make implementation easier to review because the
team can compare code against the agreed contract.

## Student Notes

Start with `contract.md`, `acceptance-tests.md`, and `responsible-use.md`.
Keep the spec small enough for another student to read.

## Related

- [Spec template](../specs/_template/README.md): files created by
  `scripts/new-spec`.
- [Scripts](../../scripts/README.md): includes the `new-spec` command.
- [Responsible use skill](../../.agents/skills/security-review/README.md):
  helpful for security-sensitive features.
- [ADRs](../adr/README.md): where feature decisions can become architecture
  records.
