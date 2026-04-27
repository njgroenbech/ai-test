# React Vite Frontend Knowledge

Use this pack when the project has a React frontend built with Vite.

## Core Conventions

- Keep the frontend isolated under `frontend/` unless the checked-in repo uses a
  different layout.
- Treat Vite as the dev/build tool and React as the UI runtime.
- Keep component data flow and state transitions readable from top to bottom.
- Keep client-side routing, build-time environment variables, and API proxying
  explicit.
- Use the `VITE_` prefix for values that must be embedded into the frontend
  build.
- Prefer composition, focused components, and explicit API clients over
  sprawling page files with inline networking logic.
- Keep render branches and effect triggers side-effect free. Compute values
  before JSX branching instead of hiding work inside conditions.

## Architecture Notes

- Expect a separate dev server in development.
- If the repo also includes a backend, make the boundary between frontend and
  backend explicit in the docs and the dev workflow.
- Prefer thin API clients and clear server-state handling over scattered fetch
  logic.
- Prefer explicit event handlers, extracted hooks, and named helpers over
  deeply nested render logic or clever abstractions that hide state changes.
- Keep build output and static serving assumptions explicit for deployment.
- Treat loading, error, empty, and responsive states as part of the feature
  contract instead of polish.
- Keep accessibility visible in implementation decisions for labels, focus
  order, keyboard behavior, and contrast.
- Keep async retries, polling, and optimistic updates explicit so reviewers can
  see the state transitions linearly.

Example Vite proxy:

```js
export default defineConfig({
  server: {
    proxy: {
      '/api': 'http://localhost:8080',
    },
  },
});
```

Example API boundary:

```js
export async function fetchMeta() {
  const response = await fetch('/api/meta');
  if (!response.ok) throw new Error('Failed to load metadata');
  return response.json();
}
```

That keeps backend coupling in one place instead of scattering raw `fetch()`
calls through the component tree.

## Testing Focus

- component behavior
- routing and page-level flows
- API client behavior and boundary errors
- build verification for production bundles
- responsive and accessibility-sensitive surfaces when UI-heavy changes land
