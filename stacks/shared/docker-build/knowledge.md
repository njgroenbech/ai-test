# Docker Build Knowledge

Use this pack when the repository builds one or more deployable Docker images.

This pack is advisory-only for generic starter files and CI jobs because Docker
layouts vary too much across projects.

## Executable Contract

This pack guarantees:

- stack context that tells the repo to treat container builds as a quality
  surface
- advisory starter notes and quality-gate guidance

This pack does not provide:

- a generic Dockerfile or compose file
- a generic CI fragment
- registry push, deployment, or environment-specific release wiring

## Core Rules

- Treat Docker builds as part of the validation surface, not just deployment.
- Keep build context boundaries clear.
- Prefer reproducible multi-stage builds when the repo contains multiple runtimes.
- Verify that the built image can start or at least load its application entrypoint.
