# PostgreSQL Quality Gates

This pack is advisory-only for executable quality gates because SQL stacks vary
by migration tool and test setup. The executable contract is:

- the manifest selects a server-side application owner
- the pack contributes the checklist below, not a generic runnable CI job

A concrete project should usually verify:

- committed migrations apply cleanly
- schema drift is detected in CI
- integration tests cover repository boundaries when SQL behavior matters
- indexes, constraints, and backfills are documented when they change
