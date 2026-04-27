# Scripts

## Why This Folder Exists

This folder contains the commands students and CI should run.

## What Goes Here

Template commands, grouped by purpose:

- **Bootstrapping:** `setup`, `bootstrap-project`, `validate-manifest`
- **Spec workflow:** `new-spec`, `clarify-spec`, `review-spec`
- **Daily group work:** `commit-dev`, `merge-to-main`, `tag-release`
- **Health and verification:** `doctor`, `status`, `verify`, `security-check`

Plus student-owned scripts your team adds when a stack is chosen:

- `test`, `lint`, `build`

## What Uses It

Students run these scripts locally. GitHub Actions and AI tools also use them
as the shared command surface.

## How It Improves Quality

Scripts keep important checks repeatable. If a command works locally and in CI,
the project is easier to trust and debug.

## Student Notes

Put project-specific test, lint, and build commands here. Keep scripts short,
explicit, and executable.

## Related

- [CI/CD runbook](../docs/runbooks/ci-cd.md): how scripts connect to GitHub
  Actions.
- [Dev container runbook](../docs/runbooks/devcontainer.md): running scripts in
  a consistent local environment.
- [GitHub workflows](../.github/workflows/README.md): CI calls these scripts.
- [Core scripts](../core/scripts/README.md): implementation behind the wrappers.
