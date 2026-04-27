## Python Django Backend Overlay

- Backend code usually lives under `backend/`.
- Keep Django project config explicit under `config/`.
- Start with thin views and introduce service boundaries when view logic stops
  being trivial.
- Treat migrations, settings, and URL contracts as first-class artifacts.
- Run the shared `scripts/verify` flow before claiming the work is done, then
  use the deeper Django checks from `quality-gates.md` when the change touches
  persistence, auth, or deployment-sensitive settings.
