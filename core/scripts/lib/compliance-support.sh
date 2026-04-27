#!/usr/bin/env bash

working_tree_changed_files() {
  local root

  root="$(repo_root)"
  if ! git -C "$root" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    return 0
  fi

  git -C "$root" status --porcelain | awk '
    {
      line = substr($0, 4)
      sub(/.* -> /, "", line)
      gsub(/^"/, "", line)
      gsub(/"$/, "", line)
      if (line != "") print line
    }
  ' | awk 'NF && !seen[$0]++'
}

is_spec_compliance_artifact_path() {
  case "$1" in
    docs/specs/_template/*)
      return 1
      ;;
  esac

  case "$1" in
    docs/specs/*/compliance-impact.md|docs/specs/*/privacy-impact.md)
      return 0
      ;;
  esac

  return 1
}

is_spec_compliance_sensitive_path() {
  case "$1" in
    docs/specs/_template/*)
      return 1
      ;;
  esac

  case "$1" in
    docs/specs/*/README.md|docs/specs/*/contract.md|docs/specs/*/acceptance-tests.md|docs/specs/*/technical-design.md|docs/specs/*/implementation-slices.md|docs/specs/*/decisions.md)
      return 0
      ;;
  esac

  return 1
}

spec_doc_changes_without_compliance_update() {
  local spec_slug="$1"
  local changed_files
  local path
  local touched='no'
  local compliance_updated='no'

  changed_files="$(working_tree_changed_files)"
  if [ -z "$changed_files" ]; then
    return 1
  fi

  if [ "$spec_slug" = '_template' ]; then
    return 1
  fi

  while IFS= read -r path; do
    [ -n "$path" ] || continue

    case "$path" in
      "docs/specs/$spec_slug/compliance-impact.md"|"docs/specs/$spec_slug/privacy-impact.md")
        compliance_updated='yes'
        ;;
      "docs/specs/$spec_slug/README.md"|"docs/specs/$spec_slug/contract.md"|"docs/specs/$spec_slug/acceptance-tests.md"|"docs/specs/$spec_slug/technical-design.md"|"docs/specs/$spec_slug/implementation-slices.md"|"docs/specs/$spec_slug/decisions.md")
        touched='yes'
        ;;
    esac
  done <<< "$changed_files"

  [ "$touched" = 'yes' ] && [ "$compliance_updated" != 'yes' ]
}

is_project_compliance_sensitive_path() {
  case "$1" in
    project.manifest.yaml|.github/workflows/*|backend/*|frontend/*|app/*|src/*|lib/*|cmd/*|internal/*|server/*|api/*|worker/*|web/*|mobile/*|ios/*|android/*|db/*|database/*|migrations/*|infra/*|terraform/*|Dockerfile|Dockerfile.*|package.json|package-lock.json|go.mod|go.sum)
      return 0
      ;;
  esac

  if is_spec_compliance_sensitive_path "$1"; then
    return 0
  fi

  return 1
}

summarize_path_list() {
  printf '%s\n' "$1" | awk '
    NF {
      count++
      if (count <= 3) {
        items[count] = $0
      }
    }
    END {
      if (count == 0) {
        exit
      }
      limit = count < 3 ? count : 3
      for (i = 1; i <= limit; i++) {
        printf "%s%s", (i == 1 ? "" : ", "), items[i]
      }
      if (count > limit) {
        printf ", +%d more", count - limit
      }
      printf "\n"
    }
  '
}

collect_compliance_change_warnings() {
  local changed_files
  local path
  local spec_slug
  local project_review_file
  local project_review_relative
  local project_sensitive=''
  local project_review_updated='no'
  local touched_specs=''
  local updated_specs=''

  changed_files="$(working_tree_changed_files)"
  if [ -z "$changed_files" ]; then
    return 0
  fi

  project_review_file="$(resolved_compliance_review_path)"
  project_review_relative="$(relative_repo_path "$project_review_file")"

  while IFS= read -r path; do
    [ -n "$path" ] || continue

    case "$path" in
      "$project_review_relative"|docs/notes/privacy-review.md|docs/notes/compliance-review.md)
        project_review_updated='yes'
        ;;
    esac

    if is_project_compliance_sensitive_path "$path"; then
      project_sensitive="$(printf '%s\n%s\n' "$project_sensitive" "$path" | awk 'NF && !seen[$0]++')"
    fi

    case "$path" in
      docs/specs/*/*)
        spec_slug="${path#docs/specs/}"
        spec_slug="${spec_slug%%/*}"
        if [ "$spec_slug" = '_template' ]; then
          continue
        fi
        if is_spec_compliance_artifact_path "$path"; then
          updated_specs="$(printf '%s\n%s\n' "$updated_specs" "$spec_slug" | awk 'NF && !seen[$0]++')"
        elif is_spec_compliance_sensitive_path "$path"; then
          touched_specs="$(printf '%s\n%s\n' "$touched_specs" "$spec_slug" | awk 'NF && !seen[$0]++')"
        fi
        ;;
    esac
  done <<< "$changed_files"

  if [ -n "$project_sensitive" ] && [ "$project_review_updated" != 'yes' ]; then
    printf 'Project compliance review may need update: changed %s but %s was not updated.\n' \
      "$(summarize_path_list "$project_sensitive")" \
      "$project_review_relative"
  fi

  while IFS= read -r spec_slug; do
    [ -n "$spec_slug" ] || continue
    if ! printf '%s\n' "$updated_specs" | grep -Fxq "$spec_slug"; then
      printf 'Spec compliance-impact may need update for %s: spec files changed but docs/specs/%s/compliance-impact.md was not updated.\n' "$spec_slug" "$spec_slug"
    fi
  done <<< "$touched_specs"
}
