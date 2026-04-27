---
name: go-gin-workflow
description: Follow the preferred workflow for Go services built with Gin. Use when implementing, testing, or reviewing a Go Gin backend selected in the project manifest.
---

# Go Gin Workflow

Use this skill alongside `stacks/go-gin-api/knowledge.md`,
`stacks/go-gin-api/AGENTS.overlay.md`, and
`stacks/go-gin-api/quality-gates.md`.

## Focus Areas

- thin handlers and explicit service boundaries
- deliberate use of `context.Context`
- predictable request validation and error translation
- small interfaces and concrete return types
- parameterized database access
- concurrency safety and goroutine lifetime ownership

## Implementation Workflow

1. Keep HTTP wiring obvious and localized.
2. Move business logic into services instead of embedding it in handlers.
3. Translate internal errors to HTTP responses at the boundary.
4. Use constructor-based dependency injection rather than globals.
5. Wrap returned errors with context and use `errors.Is` or `errors.As` when
   matching wrapped failures.
6. When concurrency is involved, review for goroutine leaks, shared state, and
   cancellation behavior before considering the change complete.

## Verification

- run `scripts/verify`
- run `cd backend && test -z "$(goimports -l .)"` and
  `cd backend && staticcheck ./...` when the tools are available
- use the Go-specific deeper checks from
  `stacks/go-gin-api/quality-gates.md` when concurrency or infrastructure code
  changes

## Review And Build Triage

1. Start with `cd backend && go test ./...` to confirm the failing scope.
2. Run `cd backend && go vet ./...` next for structural issues.
3. If installed, run `cd backend && staticcheck ./...` and
   `cd backend && test -z "$(goimports -l .)"` before changing code.
4. Fix the smallest boundary or type mismatch that explains the failure instead
   of refactoring the package graph.
5. Rerun the failing command first, then the full verification flow.

## Review Checklist

- errors are wrapped with useful context
- wrapped errors are matched with `errors.Is` or `errors.As`
- database types are not leaked through HTTP contracts
- request DTOs and domain types stay separate when the boundary is non-trivial
- tests cover service behavior and transport behavior
- parallel tests capture loop variables and isolate shared fixtures
- user-controlled paths or shell boundaries are reviewed explicitly
