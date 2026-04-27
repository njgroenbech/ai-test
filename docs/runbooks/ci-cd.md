# CI/CD Runbook

The default GitHub Actions workflow runs the same checks students run locally.

The dev container is for local development consistency. CI still runs directly
on GitHub-hosted runners through `.github/workflows/ci.yml`.

## Local Checks

Run:

```bash
scripts/doctor
scripts/verify
```

## GitHub Actions

The workflow lives at:

```text
.github/workflows/ci.yml
```

It runs:

- `scripts/doctor`
- `scripts/verify`

## Adding Stack Setup

After choosing a stack, add language setup steps to `.github/workflows/ci.yml`.

Examples:

- setup Node before running a React project
- setup Python before running a Django or Flask project
- setup Go before running a Go project

Keep test, lint, and build commands in scripts, not directly in workflow YAML.

## Expected Student Scripts

Add these when they become relevant:

```bash
scripts/test
scripts/lint
scripts/build
```

Make them executable:

```bash
chmod +x scripts/test scripts/lint scripts/build
```

## Related

- [GitHub workflows](../../.github/workflows/README.md): CI configuration notes.
- [Scripts](../../scripts/README.md): commands CI should call.
- [Dev container runbook](devcontainer.md): local environment setup.
- [GitHub Actions docs](https://docs.github.com/en/actions): official CI
  documentation.
