---
name: react-vite-workflow
description: Follow the preferred workflow for React frontends built with Vite. Use when implementing, testing, or reviewing a React Vite frontend selected in the project manifest.
---

# React Vite Workflow

Use this skill alongside `stacks/react-vite-frontend/knowledge.md`,
`stacks/react-vite-frontend/AGENTS.overlay.md`, and
`stacks/react-vite-frontend/quality-gates.md`.

## Focus Areas

- clear frontend/backend boundaries
- thin API clients instead of scattered `fetch()` calls
- accessible components and responsive layouts
- purposeful state ownership
- production build and page-flow verification

## Implementation Workflow

1. Keep app structure explicit under `frontend/` unless the checked-in repo
   differs.
2. Prefer composition and focused custom hooks over large all-purpose
   components.
3. Centralize network boundaries in API clients or service modules.
4. Treat loading, error, and empty states as part of the feature, not polish.
5. Verify responsive behavior when the change affects layout-heavy surfaces.

## Verification

- run `scripts/verify`
- use the React-specific deeper checks from
  `stacks/react-vite-frontend/quality-gates.md` when routing, UI state, or
  browser behavior changes

## Review Checklist

- UI state is not duplicated unnecessarily
- components expose clear props and responsibilities
- API boundary assumptions are explicit
- accessible labels, focus behavior, and contrast are not regressed
- build output still succeeds for the production path
