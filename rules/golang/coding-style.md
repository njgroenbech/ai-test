# Go Coding Style

Use this rule pack for Go guidance that should stay true across frameworks and
service shapes.

## Formatting And Imports

- Treat `gofmt` as mandatory.
- Prefer `goimports` when available so formatting and import cleanup stay in
  one pass.

## API And Type Design

- Keep interfaces small and consumer-owned when possible.
- Prefer accepting interfaces and returning concrete types.
- Make the zero value useful for types that are expected to be allocated
  directly.
- Keep package boundaries explicit instead of hiding ownership in generic
  utility packages.

## Error Handling

- Wrap returned errors with context near the failing operation.
- Use `errors.Is` and `errors.As` when matching wrapped errors.
- Do not ignore errors unless the code makes the intent explicit.
- Keep error messages lowercase and free of trailing punctuation unless they are
  full sentences in logs or UI strings.
