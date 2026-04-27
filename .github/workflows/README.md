# GitHub Workflows

## Why This Folder Exists

This folder contains GitHub Actions workflow files.

## What Goes Here

- CI workflow YAML
- future GitHub automation workflows if the project needs them

## What Uses It

GitHub reads this folder automatically when branches are pushed or pull requests
are opened.

## How It Improves Quality

Workflows run the same verification commands the team runs locally, which helps
catch broken changes before merge.

## Student Notes

Keep long test, lint, and build commands in scripts. Workflow YAML should call
`scripts/doctor` and `scripts/verify`.

## Related

- [GitHub folder](../README.md): why the GitHub automation surface exists.
- [Scripts](../../scripts/README.md): the local command surface used by CI.
- [CI/CD runbook](../../docs/runbooks/ci-cd.md): student-facing workflow guide.
- [GitHub Actions workflow syntax](https://docs.github.com/en/actions/using-workflows):
  official workflow documentation.
