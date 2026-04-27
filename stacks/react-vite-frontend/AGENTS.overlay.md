## React Vite Frontend Overlay

- Frontend code usually lives under `frontend/`.
- Use `npm ci` in CI and reproducible environments.
- Treat `npm run test` and `npm run build` as baseline quality gates.
- Keep API boundary assumptions explicit when the frontend talks to a separate
  backend service.
- Prefer API client modules or service wrappers over scattered raw `fetch()`
  calls.
- Keep component control flow, render branches, and async state transitions
  easy to follow linearly.
- Prefer focused components and extracted hooks over nested UI logic that hides
  state ownership.
- Verify accessibility-sensitive UI changes for labels, focus handling, and
  keyboard behavior.
- Run the shared `scripts/verify` flow before claiming the work is done, then
  use the deeper frontend checks from `quality-gates.md` when the change
  touches routing, layout, or browser behavior.
