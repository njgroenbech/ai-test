# Dev Container Runbook

The template includes a stack-neutral VS Code Dev Container under
`.devcontainer/`.

Official docs:

https://code.visualstudio.com/docs/devcontainers/containers

## When To Use It

Use the dev container when the team wants a consistent development environment
across laptops.

The default container includes only baseline project tools. It does not choose
Node, Python, Go, Java, Flutter, or any database for the project.

## Start It

1. Install VS Code.
2. Install the Dev Containers extension.
3. Install Docker Desktop or another supported Docker host.
4. Open this repository in VS Code.
5. Run:

```text
Dev Containers: Reopen in Container
```

6. In the container terminal, run:

```bash
scripts/doctor
scripts/verify
```

## Extend It

After choosing a stack, update `.devcontainer/Dockerfile`.

Keep stack tools explicit and minimal. Add only what the project needs, then
run `scripts/doctor` and `scripts/verify` again inside the container.

## Related

- [Dev container folder](../../.devcontainer/README.md): files VS Code uses.
- [Scripts](../../scripts/README.md): commands to run in the container.
- [Stack notes](../../stacks/custom/README.md): document stack-specific tools.
- [VS Code Dev Containers docs](https://code.visualstudio.com/docs/devcontainers/containers):
  official documentation.
