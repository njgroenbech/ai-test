## PWA Web Overlay

- Treat the PWA manifest and service worker as product-facing behavior, not just
  build tooling.
- Keep caching rules explicit and conservative around authenticated or mutable
  data.
- Document what offline mode actually means for the project.
- Test the upgrade path so deploys do not strand users on stale assets.
