# Python Django Backend Knowledge

Use this pack when the project has a Django-powered backend or API.

## Core Conventions

- Keep the Django project config explicit under `backend/config/`.
- Keep app code in focused Django apps instead of pushing everything into
  `settings.py` or `urls.py`.
- Treat URLs, serializers, forms, models, and services as separate concerns
  once the repo grows beyond a starter.
- Keep environment-sensitive settings explicit and review them before
  production.
- Use committed migrations and review schema changes like application code.

## API And Service Notes

- Keep health, auth, and API routes obvious in `config/urls.py`.
- Prefer thin views and move branching business logic into explicit services
  when views stop being trivial.
- Avoid hiding database behavior inside helper functions with unclear
  transaction boundaries.
- Treat admin enablement, auth, and ORM model design as deliberate follow-up
  work, not default starter assumptions.

## Executable Contract

This pack ships:

- starter files for a minimal Django backend under `backend/`
- a CI fragment that installs requirements, runs `manage.py check`, and runs
  tests
- baseline quality-gate commands for install, check, and test

This pack does not decide:

- the production settings split or secret management approach
- the auth model, admin surface, or API framework extension choices
- containerization, deployment, or background-job structure

## Testing Focus

- route and response behavior
- ORM and persistence behavior when models are added
- settings-sensitive code such as middleware, permissions, and integrations
- migration safety when schema changes land
