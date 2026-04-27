# Go Gin Backend Quality Gates

Baseline verification:

```bash
scripts/verify
```

Required Go backend commands:

```bash
cd backend && test -z "$(gofmt -l .)"
cd backend && go vet ./...
cd backend && go test ./...
```

Use these additional checks when the tools are available or when the change
touches concurrency, public contracts, external service boundaries, or other
high-risk backend behavior:

```bash
cd backend && test -z "$(goimports -l .)"
cd backend && staticcheck ./...
cd backend && go test -race ./...
cd backend && go test -cover ./...
cd backend && govulncheck ./...
```
