# Go Gin Backend Knowledge

Use this pack when the project has a Go backend using Gin. This pack fits both
API-only repos and split web apps where a separate frontend talks to the Go
service.

## Core Conventions

- Keep handlers thin and push business logic into explicit services.
- Keep request validation, auth, and serialization boundaries clear.
- Prefer constructor-based dependency injection over globals.
- Prefer small, consumer-owned interfaces and return concrete types.
- Design types so the zero value is still useful when direct allocation is the
  natural call site.
- Prefer guard clauses and extracted helpers over deep nesting in handlers or
  services.
- Use `context.Context` deliberately for cancellation and request-scoped values.
- Return explicit errors and keep error translation near the HTTP boundary.
- Wrap errors with useful context instead of returning bare failures from deep
  call chains.
- Use `errors.Is` and `errors.As` when matching wrapped domain or dependency
  errors.
- Keep branch conditions, retry decisions, and loop guards explicit and
  side-effect free.

## API And Service Notes

- Keep route registration obvious and centralized.
- Separate transport DTOs from domain models when the boundary is non-trivial.
- Validate input aggressively and return predictable error shapes.
- Avoid leaking database types directly through HTTP contracts.
- Prefer explicit package boundaries such as `handlers/`, `services/`,
  `repository/`, `middleware/`, and `config/` when the repo grows beyond a small
  single-binary app.
- Expect `backend/` as a common root when the repo also contains a frontend.
- Treat graceful shutdown, timeouts, and external-call boundaries as first-class
  design concerns instead of operational afterthoughts.

Example shape:

```go
type HealthService struct{}

func (s *HealthService) Status(ctx context.Context) string {
	return "ok"
}

func RegisterHealthRoutes(router gin.IRouter, svc *HealthService) {
	router.GET("/health", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"status": svc.Status(c.Request.Context())})
	})
}
```

That pattern keeps the Gin handler thin and keeps business logic behind an
explicit service boundary.

## Data And Reliability Notes

- Use parameterized queries.
- Think about transactions explicitly.
- Be careful with goroutine lifetimes and background work.
- Make timeouts and retry boundaries explicit when calling external services.
- Prefer `errgroup` or clearly owned worker coordination over ad hoc
  goroutine fan-out when multiple operations must succeed or fail together.
- Bound polling loops, retries, and backoff behavior explicitly instead of
  relying on open-ended control flow.
- Prefer channel- or owner-based coordination over ad hoc shared mutable state
  protected by scattered locks.
- Check shared mutable state and long-lived goroutines for race conditions when
  concurrency is introduced.
- Avoid `os/exec` for user-driven behavior unless the command boundary is
  necessary and inputs are tightly controlled.
- Clean and constrain user-controlled file paths before touching the
  filesystem.
- Avoid weakening TLS defaults without an explicit, documented reason.

## Testing Focus

- `httptest` for transport behavior
- service-level tests for domain logic
- integration tests for persistence and middleware boundaries
- race-detector runs for concurrency-sensitive code when practical
- table-driven tests for branch-heavy behavior
- named `t.Run(...)` cases so failing behavior stays obvious
- `t.Parallel()` only for isolated cases with captured loop variables and
  independent fixtures
- coverage checks when critical business paths or boundary logic change

## Verification Notes

- Keep `gofmt`, `go vet`, and `go test` in the baseline flow.
- Use `goimports -l .` and `staticcheck ./...` when the tools are available,
  especially before review or release handoff.
- Run `govulncheck ./...` when dependency or network-facing behavior changes.
