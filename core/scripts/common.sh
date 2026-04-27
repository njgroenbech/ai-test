#!/usr/bin/env bash

set -euo pipefail

repo_root() {
  cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd
}

default_branch_name() {
  local remote_head=''

  if remote_head="$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null)"; then
    printf '%s\n' "${remote_head#origin/}"
  else
    printf 'main\n'
  fi
}

manifest_tool_path() {
  printf '%s/core/scripts/manifest-tool\n' "$(repo_root)"
}

state_dir() {
  printf '%s/.meta-template\n' "$(repo_root)"
}

template_source_stamp_path() {
  printf '%s/template-source.env\n' "$(state_dir)"
}

manifest_path() {
  printf '%s/project.manifest.yaml\n' "$(repo_root)"
}

starter_manifest_path() {
  printf '%s/starter-manifest.tsv\n' "$(state_dir)"
}

relative_repo_path() {
  local path="$1"
  local root

  root="$(repo_root)"
  case "$path" in
    "$root"/*) printf '%s\n' "${path#"$root"/}" ;;
    *) printf '%s\n' "$path" ;;
  esac
}

notes_dir() {
  printf '%s/docs/notes\n' "$(repo_root)"
}

canonical_compliance_review_path() {
  printf '%s/compliance-review.md\n' "$(notes_dir)"
}

legacy_privacy_review_path() {
  printf '%s/privacy-review.md\n' "$(notes_dir)"
}

resolved_compliance_review_path() {
  local canonical_path
  local legacy_path

  canonical_path="$(canonical_compliance_review_path)"
  legacy_path="$(legacy_privacy_review_path)"

  if [ -f "$canonical_path" ]; then
    printf '%s\n' "$canonical_path"
  elif [ -f "$legacy_path" ]; then
    printf '%s\n' "$legacy_path"
  else
    printf '%s\n' "$canonical_path"
  fi
}

spec_dir_path() {
  local feature_slug="$1"
  printf '%s/docs/specs/%s\n' "$(repo_root)" "$feature_slug"
}

canonical_spec_compliance_impact_path() {
  local spec_dir="$1"
  printf '%s/compliance-impact.md\n' "$spec_dir"
}

legacy_spec_privacy_impact_path() {
  local spec_dir="$1"
  printf '%s/privacy-impact.md\n' "$spec_dir"
}

resolved_spec_compliance_impact_path() {
  local spec_dir="$1"
  local canonical_path
  local legacy_path

  canonical_path="$(canonical_spec_compliance_impact_path "$spec_dir")"
  legacy_path="$(legacy_spec_privacy_impact_path "$spec_dir")"

  if [ -f "$canonical_path" ]; then
    printf '%s\n' "$canonical_path"
  elif [ -f "$legacy_path" ]; then
    printf '%s\n' "$legacy_path"
  else
    printf '%s\n' "$canonical_path"
  fi
}

trim_quotes() {
  printf '%s' "$1" | sed -E "s/^['\"]//; s/['\"]$//"
}

slugify() {
  printf '%s' "$*" \
    | tr '[:upper:]' '[:lower:]' \
    | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//; s/-+/-/g'
}

escape_sed() {
  printf '%s' "$1" | sed -e 's/[\/&]/\\&/g'
}

yaml_scalar() {
  local file="$1"
  local key="$2"

  "$(manifest_tool_path)" scalar "$file" "$key"
}

yaml_list() {
  local file="$1"
  local key="$2"

  "$(manifest_tool_path)" list "$file" "$key"
}

manifest_stacks() {
  yaml_list "$(manifest_path)" 'stacks'
}

manifest_ai_tools() {
  yaml_list "$(manifest_path)" 'ai_tools'
}

manifest_operating_profiles() {
  yaml_list "$(manifest_path)" 'operating_profiles'
}

resolve_stack_dir() {
  local stack_name="$1"
  local root

  root="$(repo_root)"

  if [ -d "$root/stacks/custom/$stack_name" ]; then
    printf '%s/stacks/custom/%s\n' "$root" "$stack_name"
    return 0
  fi

  if [ -d "$root/stacks/$stack_name" ]; then
    printf '%s/stacks/%s\n' "$root" "$stack_name"
    return 0
  fi

  if [ -d "$root/stacks/shared/$stack_name" ]; then
    printf '%s/stacks/shared/%s\n' "$root" "$stack_name"
    return 0
  fi

  return 1
}

known_stack_names() {
  available_stack_entries | awk -F'|' '{print $1}' | awk 'NF && !seen[$0]++'
}

stack_manifest_has_list_value() {
  local manifest_file="$1"
  local key="$2"
  local wanted="$3"

  yaml_list "$manifest_file" "$key" | grep -Fxq "$wanted"
}

stack_manifest_scalar() {
  local stack_dir="$1"
  local key="$2"

  yaml_scalar "$stack_dir/manifest.yaml" "$key"
}

manifest_file_has_application_platform() {
  local manifest_file="$1"
  local wanted_platform="$2"
  local stack_name
  local stack_dir

  while IFS= read -r stack_name; do
    [ -n "$stack_name" ] || continue
    stack_dir="$(resolve_stack_dir "$stack_name" 2>/dev/null || true)"
    [ -n "$stack_dir" ] || continue
    [ "$(stack_manifest_scalar "$stack_dir" 'kind')" = 'application' ] || continue

    if stack_manifest_has_list_value "$stack_dir/manifest.yaml" 'platforms' "$wanted_platform"; then
      return 0
    fi
  done < <(yaml_list "$manifest_file" 'stacks' | awk 'NF')

  return 1
}

selected_stack_dirs() {
  local stack_name

  while IFS= read -r stack_name; do
    [ -n "$stack_name" ] || continue
    resolve_stack_dir "$stack_name"
  done < <(manifest_stacks)
}

manifest_has_application_stack() {
  local dir

  while IFS= read -r dir; do
    [ -n "$dir" ] || continue
    if [ "$(stack_manifest_scalar "$dir" 'kind')" = 'application' ]; then
      return 0
    fi
  done < <(selected_stack_dirs)

  return 1
}

available_stack_entries() {
  local root
  local dir
  local name
  local kind
  local summary

  root="$(repo_root)"

  for dir in "$root/stacks/custom"/* "$root/stacks"/* "$root/stacks/shared"/*; do
    [ -d "$dir" ] || continue
    [ -f "$dir/manifest.yaml" ] || continue

    name="$(yaml_scalar "$dir/manifest.yaml" 'name')"
    kind="$(yaml_scalar "$dir/manifest.yaml" 'kind')"
    summary="$(yaml_scalar "$dir/manifest.yaml" 'summary')"

    printf '%s|%s|%s|%s\n' "$name" "$kind" "$summary" "$dir"
  done | awk -F'|' 'NF && !seen[$1]++'
}

collect_stack_field() {
  local field="$1"
  local dir

  while IFS= read -r dir; do
    yaml_list "$dir/manifest.yaml" "$field"
  done < <(selected_stack_dirs) | awk 'NF && !seen[$0]++'
}

render_template_file() {
  local template_file="$1"
  local output_file="$2"
  local feature_name="$3"
  local feature_slug="$4"
  local render_date="$5"

  local feature_name_escaped
  local feature_slug_escaped
  local render_date_escaped

  feature_name_escaped="$(escape_sed "$feature_name")"
  feature_slug_escaped="$(escape_sed "$feature_slug")"
  render_date_escaped="$(escape_sed "$render_date")"

  sed \
    -e "s/{{FEATURE_NAME}}/$feature_name_escaped/g" \
    -e "s/{{FEATURE_SLUG}}/$feature_slug_escaped/g" \
    -e "s/{{DATE}}/$render_date_escaped/g" \
    "$template_file" > "$output_file"
}

render_project_template_file() {
  local template_file="$1"
  local output_file="$2"
  local project_name="$3"
  local project_slug="$4"
  local project_summary="$5"
  local pwa_manifest_link="${6:-}"
  local pwa_service_worker_registration="${7:-}"

  ruby -e '
    template = File.read(ARGV[0])
    replacements = {
      "{{PROJECT_NAME}}" => ARGV[2],
      "{{PROJECT_SLUG}}" => ARGV[3],
      "{{PROJECT_SUMMARY}}" => ARGV[4],
      "{{PWA_MANIFEST_LINK}}" => ARGV[5],
      "{{PWA_SERVICE_WORKER_REGISTRATION}}" => ARGV[6]
    }

    replacements.each do |placeholder, value|
      template = template.gsub(placeholder, value)
    end

    File.write(ARGV[1], template)
  ' "$template_file" "$output_file" "$project_name" "$project_slug" "$project_summary" "$pwa_manifest_link" "$pwa_service_worker_registration"
}

list_specs() {
  local root
  root="$(repo_root)"

  find "$root/docs/specs" -mindepth 1 -maxdepth 1 -type d ! -name '_template' -exec basename {} \; | sort
}

ensure_manifest_exists() {
  local manifest
  manifest="$(manifest_path)"

  if [ ! -f "$manifest" ]; then
    echo "Missing project manifest: $manifest" >&2
    exit 1
  fi
}

validate_manifest_file() {
  local manifest_file="$1"
  if [ ! -f "$manifest_file" ]; then
    echo "Missing project manifest: $manifest_file" >&2
    return 1
  fi

  "$(manifest_tool_path)" validate-manifest "$manifest_file" "$(repo_root)"
}

ensure_valid_manifest() {
  local manifest
  manifest="$(manifest_path)"
  ensure_manifest_exists
  validate_manifest_file "$manifest"
}

run_stack_commands() {
  local key="$1"
  local label="$2"
  local found=0
  local stack_dir
  local manifest_file
  local command

  while IFS= read -r stack_dir; do
    [ -n "$stack_dir" ] || continue
    manifest_file="$stack_dir/manifest.yaml"

    while IFS= read -r command; do
      [ -n "$command" ] || continue
      found=1
      printf '%s: %s\n' "$label" "$command"
      bash -lc "$command"
    done < <(yaml_list "$manifest_file" "$key")
  done < <(selected_stack_dirs)

  if [ "$found" -eq 0 ]; then
    printf 'No %s found in the selected stack packs.\n' "$key" >&2
    return 1
  fi
}

manifest_is_valid() {
  local manifest
  manifest="$(manifest_path)"
  [ -f "$manifest" ] || return 1
  validate_manifest_file "$manifest" >/dev/null 2>&1
}

json_array_from_stdin() {
  awk '
    NF {
      gsub(/\\/, "\\\\", $0)
      gsub(/"/, "\\\"", $0)
      items[++count] = $0
    }
    END {
      printf "["
      for (i = 1; i <= count; i++) {
        printf "%s\"%s\"", (i > 1 ? ", " : ""), items[i]
      }
      printf "]"
    }
  '
}

yaml_block_scalar() {
  local file="$1"
  local key="$2"
  local value="$3"

  {
    printf '%s: |\n' "$key"
    while IFS= read -r line; do
      printf '  %s\n' "$line"
    done <<< "$value"
  } >> "$file"
}

yaml_quote_string() {
  printf "'%s'" "$(printf '%s' "$1" | sed "s/'/''/g")"
}

file_sha256() {
  shasum -a 256 "$1" | awk '{print $1}'
}

preview_rendered_file() {
  local target_file="$1"
  local rendered_file="$2"
  local relative_path

  relative_path="$(relative_repo_path "$target_file")"

  if [ -f "$target_file" ]; then
    if cmp -s "$target_file" "$rendered_file"; then
      printf 'Unchanged: %s\n' "$relative_path"
    else
      printf 'Would update: %s\n' "$relative_path"
      diff -u "$target_file" "$rendered_file" || true
    fi
  else
    printf 'Would create: %s\n' "$relative_path"
    diff -u /dev/null "$rendered_file" || true
  fi
}

COMMON_LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/lib" && pwd)"
# shellcheck source=/dev/null
source "$COMMON_LIB_DIR/template-state.sh"
# shellcheck source=/dev/null
source "$COMMON_LIB_DIR/compliance-support.sh"
# shellcheck source=/dev/null
source "$COMMON_LIB_DIR/repo-validation.sh"
# shellcheck source=/dev/null
source "$COMMON_LIB_DIR/operating-profiles.sh"
# shellcheck source=/dev/null
source "$COMMON_LIB_DIR/spec-governance.sh"
