FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

USER root

# Ruby is required by core/scripts/manifest-tool, the YAML parser used by
# every manifest-reading script (setup, bootstrap-project, doctor, status,
# validate-manifest, commit-dev). Do not remove without replacing the parser.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      bash \
      ca-certificates \
      curl \
      git \
      make \
      ruby \
    && rm -rf /var/lib/apt/lists/*

# Add stack-specific tools here after the team chooses a stack.
# Examples:
# - Node.js for React or other frontend projects
# - Python tooling for Django, Flask, FastAPI, or data projects
# - Go, Java, Flutter, or other language runtimes

USER vscode
