# Linear Readability

Use this rule pack when you want a stronger bias toward code that a human can
read in one pass.

- Prefer explicit control flow and data flow over clever indirection.
- Keep conditions and loop guards side-effect free.
- Validate inputs early at public boundaries.
- Check returned errors or results explicitly.
- Keep scope narrow and mutation contained.
- Extract named helpers when nesting or scanning cost starts to climb.
- Make retries, bounds, timeouts, and ownership rules explicit.
