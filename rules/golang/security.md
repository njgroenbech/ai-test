# Go Security

Use this rule pack for common Go security review reminders.

## Input And Process Boundaries

- Do not pass user-controlled input directly into `os/exec`.
- Prefer direct library calls over shelling out when a standard package or
  dependency already covers the job.
- Keep secrets in environment variables or secret stores, not in source or test
  fixtures.

## Filesystem And Path Safety

- Clean and validate user-controlled paths before file access.
- Combine `filepath.Clean` with an explicit allowed-root or prefix check when
  paths must stay inside a workspace or storage boundary.

## Network And Transport

- Make timeouts explicit with `context.Context`.
- Avoid `InsecureSkipVerify: true` unless there is a documented, temporary
  reason and compensating controls.
- Prefer default-safe TLS settings over custom dialers or transports unless the
  need is concrete.

## Dependency And Review Checks

- Use parameterized queries for database access.
- Run `govulncheck ./...` for dependency-sensitive backend changes.
- Treat auth, authorization, and sensitive-data logging as first-class review
  concerns.
