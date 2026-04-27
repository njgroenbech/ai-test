---
name: security-review
description: Review secrets, trust boundaries, input handling, auth, shell and query boundaries, and sensitive-data exposure before calling risky work done.
---

# Security Review

Use this skill when code or repo workflow changes touch authentication,
authorization, user input, files, secrets, outbound requests, or sensitive
data.

## When To Use

- new API endpoints or background jobs
- auth or permission changes
- file upload, storage, or export flows
- shelling out or process execution
- SQL or persistence boundary changes
- secret handling or third-party integrations
- logging, analytics, or data-retention changes

## Core Checklist

1. Secrets stay out of source, checked-in config, fixtures, and logs.
2. User input is validated at the boundary before business logic or persistence.
3. SQL and command execution paths use parameterized APIs or safe library calls,
   not string-built commands.
4. User-controlled file paths are cleaned and constrained to an allowed root.
5. Auth and authorization checks happen before sensitive reads, writes, or
   admin actions.
6. Sensitive data is minimized in logs, errors, telemetry, and exports.
7. Dependencies, transport settings, and outbound network behavior keep secure
   defaults unless there is a documented reason to weaken them.

## Review Workflow

1. Identify the trust boundary: who controls the input, file, URL, secret, or
   action.
2. Search the changed files for secrets, shell execution, raw queries, path
   handling, auth checks, and sensitive logging.
3. Verify validation and authorization at the first public boundary, not after
   state has already changed.
4. Run `scripts/security-check` and any stack-specific security checks that fit
   the change, such as dependency audit commands or boundary-focused tests.
5. Record any residual risk in the spec or responsible-use notes instead of
   hand-waving it away.

## Review Prompts

- Could untrusted input reach a shell, query, template, redirect, or file path?
- Could this change expose secrets, credentials, tokens, or personal data in
  logs or error bodies?
- Could a low-privilege actor trigger an admin or cross-tenant action?
- Did this change add a new vendor, data flow, or retention assumption that
  should update responsible-use notes?

## Output

Report:

- the highest-risk findings first
- the affected file or boundary
- which checks were run
- any residual risk or follow-up work that still needs an owner
