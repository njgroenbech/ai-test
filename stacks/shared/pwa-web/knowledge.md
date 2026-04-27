# PWA Web Knowledge

Use this pack when a web frontend should behave like an installable progressive
web app.

## Core Conventions

- Treat installability, offline behavior, and update behavior as explicit
  product choices rather than incidental framework defaults.
- For React + Vite, prefer `vite-plugin-pwa` or an equivalent setup that keeps
  the app manifest, service worker, and asset generation in source control.
- Keep icons, theme color, background color, display mode, and app naming
  consistent across the manifest and the product docs.

## Service Worker Rules

- Use a narrow caching strategy. Cache versioned static assets aggressively, but
  be conservative with API responses, authenticated routes, and mutable data.
- Make the update path explicit. Decide whether the app should auto-refresh,
  prompt for reload, or wait for the next launch.
- Do not claim full offline support unless the product actually defines what
  should work without the network.

## Testing Focus

- manifest validity and installability
- service worker registration and update flow
- stale asset and cache invalidation behavior after deploys
- mobile browser behavior for launch icons, splash screens, and standalone mode
