# AI-Assisted Student Project Template

This repository is a starting point for BA student software projects that use
AI tools such as Claude, Codex, or Gemini.

It is not a finished app framework. It gives you a clear project structure, a
shared way to work with AI, a place for documentation, and a small set of
scripts that your team can extend as you choose your own technology stack.

## Quick Start

After creating a new repo from this template on GitHub, open a terminal
and run these commands one at a time:

```bash
git clone <your-repo-url>
cd <your-repo-name>

scripts/doctor          # Check your environment is ready
scripts/setup           # Configure project name, summary, and notes

cp .env.example .env    # Open .env and replace <github_access_token> with your real PAT
```

`.env` is gitignored — your real token stays on your machine and is
**never** pushed to the GitHub repo. Each teammate sets their own
tokens locally; the template ships only the placeholder file
(`.env.example`).

That is the minimum to get going. The full walkthrough is in
[First 30 Minutes](#first-30-minutes) below.

## Start An AI Assistant

Once the setup commands above have run, you are ready to use the
template with an AI coding assistant. Stay in the same terminal
(in the project directory) and start whichever assistant your team
has installed:

```bash
claude          # Claude Code
codex           # Codex CLI
gemini          # Gemini CLI
```

Each tool reads the shared project rules from `AGENTS.md` and the
matching per-tool adapter (`CLAUDE.md`, `CODEX.md`, `GEMINI.md`). They
also pick up the MCP servers configured in `.mcp.json`,
`.codex/config.toml`, and `.gemini/settings.json`, so they can reach
GitHub and Playwright out of the box (see [MCP Servers](#mcp-servers)).

Your first message should ask the assistant to orient itself in the
repo:

```text
Read AGENTS.md, then README.md and project.manifest.yaml. Summarize
what this project is, what tools and rules are configured, and what
you would suggest doing first.
```

From there, work feature by feature: create a spec with
`scripts/new-spec my-feature`, fill in at least `contract.md`,
`acceptance-tests.md`, and `responsible-use.md`, then ask the AI to
implement the spec slice by slice. Run `scripts/verify` before each
commit. See [First 30 Minutes](#first-30-minutes) for the longer
walkthrough.

## What You Get

- one shared instruction file for all AI tools: `AGENTS.md`
- thin adapters for Claude, Codex, and Gemini
- shared AI skills in `.agents/skills/`
- a standard documentation structure under `docs/`
- reusable project rules under `rules/`
- a stack-neutral VS Code Dev Container under `.devcontainer/`
- GitHub Actions CI under `.github/`
- simple scripts for setup, status, specs, verification, and security
- example project layouts you can copy from

## Important Idea

The template gives you the project operating model. You choose the stack.

That means your group decides whether the project uses React, Django, Flask,
Node, Go, Flutter, plain HTML, or something else. After choosing, document the
choice and add simple scripts such as:

- `scripts/test`
- `scripts/lint`
- `scripts/build`

`scripts/verify` and GitHub Actions will run those scripts automatically when
they exist.

## Folder Tour

### `AGENTS.md`

The main rulebook for AI coding agents. Claude, Codex, and Gemini should all
follow this file.

### `CLAUDE.md`, `CODEX.md`, `GEMINI.md`, `.claude/`, `.codex/`, `.gemini/`

Thin tool-specific wrappers — one top-level redirect file per supported AI
tool, plus a folder for tool-specific configuration and commands. These
should stay small. Put shared rules in `AGENTS.md`, not in three different
AI-specific places.

### `.agents/skills/`

Reusable AI workflows. A skill is a short instruction file that tells an AI how
to do a repeatable job, such as verification or security review.

### `scripts/`

Project commands. Start with the built-in commands, then add your own stack
scripts when your team chooses technologies.

Built-in commands, grouped by purpose:

- **Bootstrapping:** `scripts/setup`, `scripts/bootstrap-project`,
  `scripts/validate-manifest`
- **Spec workflow:** `scripts/new-spec`, `scripts/clarify-spec`,
  `scripts/review-spec`
- **Daily group work:** `scripts/commit-dev`, `scripts/merge-to-main`,
  `scripts/tag-release`
- **Health and verification:** `scripts/doctor`, `scripts/status`,
  `scripts/verify`, `scripts/security-check`

Optional scripts your team can add when you choose a stack:

- `scripts/test`
- `scripts/lint`
- `scripts/build`

### `docs/`

Project documentation. Use this folder for specs, decisions, notes, and
runbooks.

Common locations:

- `docs/specs/` for feature specs
- `docs/adr/` for architecture decisions
- `docs/notes/` for research and project notes
- `docs/runbooks/` for repeatable procedures
- `docs/meta/` for project operating documents

### `rules/`

Reusable coding and project rules. These are optional helpers that supplement
`AGENTS.md`.

### `.devcontainer/`

A small VS Code Dev Container definition. It gives students a consistent
baseline environment with project tooling: Git, Bash, Curl, Make, and Ruby.
Ruby is required by the template's manifest parser
(`core/scripts/manifest-tool`); the rest are general-purpose tools. Add
stack-specific tools later after your team chooses technologies.

### `core/`

Implementation details for the scripts in `scripts/`. Students rarely need
to open this folder. The wrappers in `scripts/` are the public surface;
everything in `core/` is internal and may change between template versions.

### `.meta-template/`

Generated project state, written by `scripts/bootstrap-project`. Holds a
small JSON snapshot of project context that AI tools and template scripts
read. Do not edit by hand.

### `stacks/custom/`

Your team-owned stack notes. Use this folder to explain your chosen stack to AI
tools and future teammates.

### `examples/`

Reference material. Copy ideas from here, but do not assume the examples are
the required way to build your project.

### `.github/`

GitHub Actions workflows. The default CI runs the same scripts you run locally.

## First 30 Minutes

Follow these steps when starting a new project.

### 1. Create Your Repository

Create a new repository from this template on GitHub.

Clone it to your machine:

```bash
git clone <your-repo-url>
cd <your-repo-name>
```

### 2. Optional: Open In The Dev Container

If you use VS Code and Docker, open the command palette and run:

```text
Dev Containers: Reopen in Container
```

This uses `.devcontainer/` to start a consistent baseline environment. You can
skip this step if your local machine already has the tools you need.

### 3. Check Your Environment

Run:

```bash
scripts/doctor
```

This checks that the basic tools are available and that the project structure
looks right.

### 4. Set Up Access Tokens

The pre-configured AI tools (Claude Code, Codex, Gemini) use a GitHub MCP
server that needs a GitHub personal access token to read repos, PRs, and
issues.

Create a GitHub PAT at https://github.com/settings/tokens with the `repo`
scope (add `read:org` if your work involves a GitHub organization).

Copy the example secrets file to a real one and fill in the token:

```bash
cp .env.example .env
# Edit .env and replace the placeholder with your real token.
```

Make the variable available to your AI tool by exporting it in the shell
you launch the tool from, sourcing `.env` before each session
(`set -a; source .env; set +a`), or using `direnv` for per-project
auto-load.

`.env` is already in `.gitignore`. `.env.example` is the only
secrets-related file that ships checked-in, and it must contain
placeholders only. Add new variables to `.env.example` (with placeholder
values) as your project needs them so future teammates know what to set.

### 5. Configure The Project

Run:

```bash
scripts/setup
```

Answer the prompts. The setup script updates `project.manifest.yaml` and writes
short setup notes under `docs/meta/`.

### 6. Read The Manifest

Open:

```text
project.manifest.yaml
```

Check that the project name, summary, AI tools, and stack notes make sense.

At the start, it is fine for `stacks:` to be empty. Add a custom stack later
when your group has made a real technology choice.

### 7. Choose Your Stack

Discuss what your team wants to build and which technologies fit the project.

Then write a short note in `stacks/custom/`, for example:

```text
stacks/custom/my-stack/README.md
```

Include:

- programming language
- framework
- database or storage
- how to run the project
- how to test it
- any important security concerns

### 8. Add Your Project Scripts

When your stack is chosen, add the scripts your project needs.

Recommended scripts:

```bash
scripts/test
scripts/lint
scripts/build
```

Make each script executable:

```bash
chmod +x scripts/test scripts/lint scripts/build
```

You do not need all three on day one. Add them when they become useful.

### 9. Create Your First Feature Spec

Run:

```bash
scripts/new-spec my-first-feature
```

This creates:

```text
docs/specs/my-first-feature/
```

Start by filling in:

- `contract.md`
- `acceptance-tests.md`
- `responsible-use.md`

### 10. Ask AI To Work From The Spec

When using Claude, Codex, or Gemini, ask it to:

1. read `AGENTS.md`
2. read your feature spec
3. follow your project scripts
4. keep changes small and understandable
5. run `scripts/verify` before calling work done

### 11. Verify Locally

Run:

```bash
scripts/verify
```

This runs:

- repository hygiene checks
- `scripts/security-check`
- `scripts/test` if it exists
- `scripts/lint` if it exists
- `scripts/build` if it exists

### 12. Push And Let CI Run

Create a branch, commit your work, and push it:

```bash
git switch -c feature/my-first-feature
git add .
git commit -m "Add first feature spec"
git push origin feature/my-first-feature
```

Open a pull request on GitHub. GitHub Actions will run the same verification
flow.

## Daily Workflow

Use this loop for normal project work:

1. Create or update a spec in `docs/specs/`.
2. Ask AI to plan or implement against that spec.
3. Review the changes yourself.
4. Run `scripts/verify`.
5. Commit on a feature branch.
6. Open a pull request.
7. Fix CI failures before merging.

## How To Use AI In This Repo

All supported AI tools should follow the same approach.

- Shared rules live in `AGENTS.md`.
- Tool-specific files stay thin.
- Reusable workflows live in `.agents/skills/`.
- Project decisions live in `docs/`.
- Stack notes live in `stacks/custom/`.
- Verification happens through scripts.

Good prompt:

```text
Read AGENTS.md and docs/specs/my-feature/. Then implement the smallest useful
version. Use the existing project style. Run scripts/verify before you finish.
```

Less useful prompt:

```text
Build the whole app.
```

## MCP Servers

The AI tools (Claude Code, Codex, Gemini) come pre-configured with two
Model Context Protocol servers so a student team has working AI
capabilities on day one:

- **GitHub** — repos, PRs, issues. Set `GITHUB_PERSONAL_ACCESS_TOKEN`
  (see "Set Up Access Tokens" above).
- **Playwright** — browser automation and end-to-end testing. No setup
  required; the package downloads on first use via `npx`.

Configuration lives in `.mcp.json` (Claude Code, project-scoped),
`.codex/config.toml`, and `.gemini/settings.json`. Claude Code prompts
each user to approve project-scoped MCP servers the first time it opens
the repo. See `.codex/mcp.optional.toml.example` for additional servers
a team can copy in.

## CI/CD

The default GitHub Actions workflow is intentionally simple.

It runs:

```bash
scripts/doctor
scripts/verify
```

Do not duplicate your test logic inside GitHub Actions. Put project-specific
logic in scripts such as `scripts/test`, `scripts/lint`, and `scripts/build`.
Then both your laptop and CI run the same commands.

## Dev Container

This template includes a small VS Code Dev Container in `.devcontainer/`.

Use it when you want the whole team to start from the same baseline development
environment. It does not install a full app stack by default. After choosing
your stack, extend `.devcontainer/Dockerfile` with only the tools your project
actually needs.

## Security

Run:

```bash
scripts/security-check
```

The default security check looks for common mistakes such as secret-like files
and unsafe project hygiene issues. Your team can extend it as your stack becomes
more specific.

Keep secrets in a local `.env` file (gitignored). Use `.env.example` as the
template — it lists which variables your team needs and ships with placeholder
values only. See "Set Up Access Tokens" above for the full setup flow.

Never commit:

- `.env` (the real one — `.env.example` is fine)
- private keys
- passwords
- API tokens
- database URLs with credentials

## Responsible Use

Some courses may require privacy, accessibility, or AI-use documentation. This
template keeps that material optional by default.

For each feature, use `responsible-use.md` to record:

- personal data concerns
- accessibility concerns
- security concerns
- AI-generated content or AI decision-making concerns
- anything the team should check before release

## Useful Commands

These are **shell commands** — open a terminal in the project directory and
run them. Inside **Claude Code**, every public command also has a
slash-command alias (e.g. `/doctor` runs `scripts/doctor`); see
`.claude/commands/`. **Codex** and **Gemini** do not support custom
user-defined slash commands today, so in those tools run the shell form
below.

```bash
# Bootstrapping
scripts/setup              # Configure project name, summary, and notes
scripts/bootstrap-project  # Generate gitignore, GitHub templates, CI config
scripts/validate-manifest  # Check project.manifest.yaml is well-formed

# Spec workflow
scripts/new-spec name      # Create a feature spec directory
scripts/clarify-spec name  # Walk through spec governance questions
scripts/review-spec name   # Check a spec is complete before implementation

# Daily group work
scripts/commit-dev         # Run gates, commit, warn on drift
scripts/merge-to-main      # Open a PR with a generated message
scripts/tag-release        # Create a semver release tag

# Health and verification
scripts/doctor             # Check local setup
scripts/status             # Show project status
scripts/verify             # Run all available checks
scripts/security-check     # Run lightweight security checks
```

## When You Add A Stack

After your group chooses a stack:

1. Document it under `stacks/custom/`.
2. Add `scripts/test` if tests exist.
3. Add `scripts/lint` if linting exists.
4. Add `scripts/build` if the project has a build step.
5. Run `scripts/verify`.
6. Make sure GitHub Actions passes.

## Design Principle

Keep the project understandable.

Prefer simple files, clear scripts, and explicit decisions over hidden
automation. The goal is for a teammate, teacher, or AI assistant to understand
the project by reading the repository from top to bottom.
