# React Vite Frontend Quality Gates

Baseline verification:

```bash
scripts/verify
```

Required frontend commands:

```bash
cd frontend && npm ci
cd frontend && npm run test
cd frontend && npm run build
```

If the repo uses different package-manager or script names, follow the checked-in
project config and CI instead.

When the repo supports them and the change affects browser behavior, also
consider:

```bash
cd frontend && npm run lint
```

For layout-heavy or routing-heavy changes, add responsive and page-flow checks
before calling the work done.
