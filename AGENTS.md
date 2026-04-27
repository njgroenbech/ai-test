# Project Instructions

This file is the canonical shared instruction file for AI coding agents in this
repository. Claude, Codex, Gemini, and any other coding assistant should follow
these rules first.

## Scope

- Keep shared project rules here.
- Keep tool-specific behavior in native wrappers or config files such as
  `CLAUDE.md`, `GEMINI.md`, `.claude/`, `.gemini/`, or `.codex/`.
- Keep reusable AI workflows in `.agents/skills/`.
- Keep project documentation in `docs/`.
- Keep local development environment guidance in `.devcontainer/`.
- Keep student-owned stack notes in `stacks/custom/`.
- If a tool-specific file conflicts with this file on a shared project rule,
  `AGENTS.md` wins.

## Project Snapshot

- This repository is a slim AI-assisted project template for BA students.
- The template provides a project operating model, not a complete app stack.
- Students choose their own technologies and document those choices.
- The default workflow is intentionally small and script-driven.
- Generated or bootstrapped projects should remain readable without hidden
  generator magic.

## Read Order

Before making project-sensitive decisions, read these in order:

1. `AGENTS.md`
2. `README.md`
3. `project.manifest.yaml`
4. `docs/meta/setup-brief.md` (created by `scripts/setup`)
5. `docs/meta/next-steps.md` (created by `scripts/setup`)
6. relevant feature specs under `docs/specs/`
7. stack notes under `stacks/custom/` when the task depends on the chosen stack
8. relevant files under `rules/common/` before generating or modifying code
9. relevant files under `rules/<language>/` when the task involves a language with a rules folder

Treat `docs/meta/stack-profile.md` and `.meta-template/project-context.json` as
optional generated context. They are helpful, but they do not replace the files
above.

## AI Tool Architecture

- `AGENTS.md` contains shared rules.
- `CLAUDE.md`, `GEMINI.md`, `.claude/`, `.codex/`, and `.gemini/` are thin
  adapters.
- `.agents/skills/` contains reusable workflows that should work across AI
  tools.
- Do not duplicate the same workflow in three different AI-specific locations.
- Prefer scripts over hidden AI-only behavior.

## Student Stack Ownership

- Do not assume a specific framework, language, database, or hosting provider.
- Students should document stack choices under `stacks/custom/`.
- If the project needs tests, linting, or builds, prefer adding executable
  scripts:
  - `scripts/test`
  - `scripts/lint`
  - `scripts/build`
- `scripts/verify` should remain the shared entry point that runs available
  checks.

## Branch And PR Rules

- Default small-team branching model: `main` plus short-lived `feature/*`,
  `fix/*`, `docs/*`, or `setup/*` branches.
- Treat `main` as the releasable branch.
- Never commit directly to `main` when preparing work intended for review.
- Never push directly to `origin/main`.
- Never force-push.
- Merge to `main` through a pull request.

## Secret Safety

- Never read, print, or commit `.env`, `*.pem`, `*.key`, or other secret-bearing
  files.
- Never hardcode API keys, tokens, passwords, or database URLs.
- Keep local-only settings and credentials out of version control.
- If a feature needs credentials, document the environment variable names, not
  the values.
- Use `.env.example` (checked-in, placeholders only) to declare which
  environment variables the project needs. Real values go in a local `.env`
  (gitignored). See `README.md` "Set Up Access Tokens".

## Working Rules

- Prefer straightforward solutions that fit the current codebase.
- Keep the workflow portable across Claude, Codex, and Gemini.
- Do not invent infrastructure or framework structure that the repo does not
  need yet.
- Prefer explicit files and scripts over hidden generation behavior.
- Keep `.devcontainer/` stack-neutral until the team chooses real project
  technologies.
- Keep changes scoped to the task.
- When changing workflow behavior, update the README or relevant docs.

## Readable Code Bias

- Optimize for code that a competent teammate can understand in one
  top-to-bottom pass.
- Prefer explicit control flow and data flow over hidden indirection.
- Keep branch conditions, loop guards, and render conditions side-effect free.
  Compute values first, then branch.
- Validate inputs at public boundaries and check returned errors or results
  explicitly.
- Prefer focused functions and shallow nesting.
- Keep variable scope and mutable state as narrow as practical.

## Documentation Outputs

- `docs/` is the standard output location for project artifacts created during
  AI-assisted work.
- When asked to produce specs, plans, ADRs, retros, implementation notes, or
  runbooks, write the result to files under `docs/`, not only in chat.
- Prefer stable locations:
  - `docs/specs/` for feature specifications
  - `docs/adr/` for architecture decisions
  - `docs/notes/` for research, handoff, and implementation notes
  - `docs/runbooks/` for operational procedures
  - `docs/meta/` for project-operating-model documents

## Spec Workflow

- Specs use the directory format under `docs/specs/{feature-name}/`.
- Use `scripts/new-spec feature-name` to create a spec directory.
- Expected files are:
  - `README.md`
  - `contract.md`
  - `acceptance-tests.md`
  - `responsible-use.md`
  - `technical-design.md`
  - `implementation-slices.md`
  - `decisions.md`
  - `glossary.md`
- Start with `contract.md`, `acceptance-tests.md`, and `responsible-use.md`.
- Keep specs short enough that a teammate can review them.

## Quality Gates

- `scripts/verify` is the canonical shared verification entry point.
- `scripts/verify` runs repository hygiene, security checks, and any executable
  student-owned scripts it finds:
  - `scripts/test`
  - `scripts/lint`
  - `scripts/build`
- GitHub Actions should call the same scripts instead of duplicating logic.
- If stack-specific CI becomes necessary, keep the detailed commands in scripts
  and call those scripts from CI.

## Public Scripts

The student-facing command surface in `scripts/`, grouped by purpose:

- **Bootstrapping:** `setup`, `bootstrap-project`, `validate-manifest`
- **Spec workflow:** `new-spec`, `clarify-spec`, `review-spec`
- **Daily group work:** `commit-dev`, `merge-to-main`, `tag-release`
- **Health and verification:** `doctor`, `status`, `verify`, `security-check`

Implementation lives in `core/scripts/`; the entries in `scripts/` are thin
wrappers and form the stable public surface.

## Responsible Use

- Full compliance workflows are optional course material in this slim template.
- For normal feature work, use `responsible-use.md` to record privacy,
  accessibility, security, and AI-use concerns.
- If a feature collects personal data, affects accessibility, introduces
  tracking, or uses AI-generated outputs in a user-facing way, document the
  risk and the mitigation before implementation is called done.

## Definition Of Done

- The requested behavior or documentation change is complete.
- Relevant docs or instructions are updated.
- `scripts/verify` passes, or failures are reported clearly.
- Security-sensitive changes have been checked with `scripts/security-check`.
- The work is understandable to a student teammate reading the repo for the
  first time.
