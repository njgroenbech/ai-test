# Linear Readability

This template adopts a small set of portability-safe readability rules inspired
by safety-critical guidance such as the JPL Institutional Coding Standard for
the C Programming Language.

The goal is not to turn every generated repo into a C subset. The goal is to
keep code simple enough that a human reviewer can understand it linearly, under
time pressure, without reconstructing hidden control flow or ownership rules.

## Imported Principles

- Prefer explicit control flow over cleverness.
- Keep branch conditions and loop guards side-effect free.
- Validate inputs early at public boundaries.
- Check returned errors and results explicitly, or discard them intentionally.
- Keep scope narrow and mutable state contained.
- Prefer focused functions, components, and helpers over long units with deep
  nesting.
- Make retries, loop bounds, timeouts, and concurrency ownership explicit.

## How The Template Uses This

- `AGENTS.md` carries the shared repo-wide readability bias.
- `stacks/go-gin-api/` applies it to handlers, services, retries, and
  concurrency ownership.
- `stacks/react-vite-frontend/` applies it to component structure, async state,
  and render-time clarity.
- `rules/common/linear-readability.md` provides a short reusable rule pack for
  repos that want to reinforce the same guidance in reviews or local overlays.

## What We Deliberately Do Not Import As Global Hard Rules

- no universal 60-line function limit
- no blanket recursion ban outside stack-specific contexts
- no blanket ban on callbacks or function values
- no C-specific pointer, typedef, or preprocessor rules

Those constraints can be useful in narrow environments, but they are too rigid
for a general multi-stack template. The reusable part is the bias toward
explicitness, bounded complexity, and human-readable control flow.

## Practical Review Questions

- Can a teammate follow this file from top to bottom without jumping through
  indirection?
- Are branch conditions pure, or do they hide mutations, IO, or expensive work?
- Are boundary validations and error paths obvious near the boundary?
- Is concurrency ownership explicit, or is mutable state shared casually?
- Would one or two named helpers make this easier to scan than one longer unit?
