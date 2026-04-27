#!/usr/bin/env bash

set -euo pipefail

repo_validation_file_list() {
  local root="${1:-$(repo_root)}"

  if git -C "$root" rev-parse --show-toplevel >/dev/null 2>&1; then
    git -C "$root" ls-files
  else
    (
      cd "$root"
      rg --files --hidden \
        -g '!**/.git/**' \
        -g '!**/node_modules/**' \
        -g '!**/coverage/**' \
        -g '!**/.next/**' \
        -g '!**/.dart_tool/**' \
        -g '!**/dist/**'
    )
  fi | awk '
    $0 == "README.md" ||
    $0 == "AGENTS.md" ||
    $0 == "CLAUDE.md" ||
    $0 == "GEMINI.md" ||
    $0 == "project.manifest.yaml" {
      print
      next
    }
    $0 ~ /^(\.agents|\.claude|\.codex|\.gemini|\.github|\.meta-template|core\/scripts|docs|examples|rules|schemas|scripts|stacks)\// {
      print
    }
  ' | awk 'NF && !seen[$0]++'
}
