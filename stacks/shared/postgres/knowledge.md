# PostgreSQL Knowledge

Use this pack when the project relies on PostgreSQL.

This pack is advisory-only for generic starter files and CI jobs because schema
tooling and integration-test setups vary across projects.

## Executable Contract

This pack guarantees:

- manifest-level stack context for PostgreSQL-backed repos
- advisory starter notes and quality-gate guidance
- validation that a server-side application stack owns migrations and access

This pack does not provide:

- a generic migrations directory or migration tool
- a generic CI job for database setup
- ORM configuration, seed data, or local container orchestration

## Core Rules

- Prefer explicit schema changes and committed migrations.
- Use parameterized queries.
- Add indexes intentionally and document why they exist.
- Think about transaction boundaries and isolation when correctness matters.
- Keep timestamps, time zones, and ID strategy consistent across the project.

## Operational Notes

- Avoid hiding expensive queries behind innocent-looking helpers.
- Be explicit about uniqueness and foreign key constraints.
- Treat backfills and destructive migrations as operational work, not just code.
- Keep the server-side ownership boundary explicit; mobile or browser clients
  should not own direct PostgreSQL access in this template model.
