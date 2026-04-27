## Go Gin Backend Overlay

- Backend code commonly lives under `backend/` in split frontend/backend repos.
- Keep handlers thin and service boundaries explicit.
- Prefer clear package ownership over deep shared utility folders.
- Treat HTTP contracts, validation, and error handling as first-class behavior.
- Prefer small interfaces, concrete return types, and useful zero values over
  defensive abstraction layers.
- Prefer guard clauses, focused helpers, and side-effect-free branch conditions
  over deep nesting.
- Wrap errors with useful context, use `errors.Is` and `errors.As` for matching,
  and keep HTTP error translation near the
  boundary.
- Review concurrency-sensitive code for goroutine ownership, cancellation,
  retries, loop bounds, and race risks.
- Review user-controlled paths, shell boundaries, and TLS overrides as security
  boundaries, not implementation detail.
- Run the shared `scripts/verify` flow before claiming the work is done, then
  use the deeper Go checks from `quality-gates.md` when the change touches
  concurrency, infrastructure, public contracts, or dependency-sensitive
  behavior.
