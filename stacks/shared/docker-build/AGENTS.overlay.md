## Docker Build Overlay

- Verify Docker builds for repos that ship containers.
- Keep Docker validation separate from deployment-specific logic when possible.
- Be explicit about which image is built and what minimal smoke check proves it is usable.
- Document the Dockerfile path and smoke command before treating this pack as
  fully executable in CI.
