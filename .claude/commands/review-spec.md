# /review-spec - Check A Spec Is Complete Before Implementation

When this command is invoked:

1. parse the feature name argument or ask for one
2. run `scripts/review-spec {feature-name}`
3. report missing required content (`contract.md`, `acceptance-tests.md`,
   `responsible-use.md`) and any optional sections that look worth filling
4. recommend either closing the gaps or proceeding to implementation

Follow:

- `AGENTS.md`
- `docs/specs/{feature-name}/`
- `docs/specs/_template/README.md`
