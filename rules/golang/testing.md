# Go Testing

Use this rule pack when testing expectations should stay portable across Go
stacks.

## Core Patterns

- Prefer table-driven tests for branch-heavy logic.
- Use `t.Run(...)` so failing cases stay named and isolated.
- Mark helper functions with `t.Helper()`.
- Use `httptest` at HTTP boundaries and service-level tests for domain logic.

## Parallel And Concurrency Safety

- Use `t.Parallel()` only when test cases are independent and setup is
  isolated.
- Rebind range variables before parallel subtests.
- Run `go test -race ./...` when concurrency, shared state, or goroutine
  lifetimes change.

## Verification

- Keep `go test ./...` in the normal verification path.
- Add `go test -cover ./...` when critical business paths or boundary behavior
  change.
- Run `staticcheck ./...` and `goimports -l .` when the tools are available,
  especially before review or PR handoff.
