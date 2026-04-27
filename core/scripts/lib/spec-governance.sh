#!/usr/bin/env bash

normalize_governance_status() {
  printf '%s' "$1" \
    | tr '[:upper:]' '[:lower:]' \
    | sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//; s/[[:space:]]+/ /g'
}

extract_markdown_status_value() {
  local file_path="$1"
  local status_line=''

  if [ ! -f "$file_path" ]; then
    printf 'missing'
    return 0
  fi

  status_line="$(sed -n 's/^\*\*Status:\*\* //p' "$file_path" | head -n 1)"
  if [ -n "$status_line" ]; then
    printf '%s' "$status_line"
  else
    printf 'unset'
  fi
}

status_is_complete() {
  case "$(normalize_governance_status "$1")" in
    ready|complete|completed|done|approved|implemented|accepted|shipped|active|not\ applicable|n/a|not-applicable)
      return 0
      ;;
  esac

  return 1
}

status_is_draftish() {
  case "$(normalize_governance_status "$1")" in
    ''|unset|missing|draft|todo|required|pending|planned|in\ progress|in-progress|review|needs\ review|needs-review)
      return 0
      ;;
  esac

  return 1
}

spec_contract_file() {
  printf '%s/contract.md\n' "$1"
}

spec_technical_design_file() {
  printf '%s/technical-design.md\n' "$1"
}

spec_sign_off_path() {
  printf '%s/sign-off.md\n' "$1"
}

spec_review_notes_path() {
  printf '%s/review-notes.md\n' "$1"
}

knowledge_harvest_dir() {
  printf '%s/docs/notes/system-knowledge\n' "$(repo_root)"
}

knowledge_harvest_index_path() {
  printf '%s/README.md\n' "$(knowledge_harvest_dir)"
}

knowledge_harvest_entry_path() {
  local spec_slug="$1"
  printf '%s/%s.md\n' "$(knowledge_harvest_dir)" "$spec_slug"
}

sign_off_required_for_repo() {
  manifest_has_operating_profile 'compliance-heavy'
}

sign_off_recommended_for_repo() {
  manifest_has_operating_profile 'product-app' || sign_off_required_for_repo
}

spec_contract_status() {
  extract_markdown_status_value "$(spec_contract_file "$1")"
}

spec_design_status() {
  extract_markdown_status_value "$(spec_technical_design_file "$1")"
}

spec_compliance_status() {
  extract_markdown_status_value "$(resolved_spec_compliance_impact_path "$1")"
}

spec_sign_off_status() {
  extract_markdown_status_value "$(spec_sign_off_path "$1")"
}

spec_requires_human_sign_off() {
  local spec_dir="$1"

  if ! sign_off_required_for_repo; then
    return 1
  fi

  if status_is_draftish "$(spec_contract_status "$spec_dir")"; then
    return 1
  fi

  return 0
}

sign_off_expectation_for_spec() {
  local spec_dir="$1"

  if spec_requires_human_sign_off "$spec_dir"; then
    printf 'required\n'
  elif sign_off_required_for_repo; then
    printf 'required after contract\n'
  elif sign_off_recommended_for_repo; then
    printf 'recommended\n'
  else
    printf 'not requested\n'
  fi
}

spec_sign_off_label() {
  local spec_dir="$1"
  local expectation
  local sign_off_status

  expectation="$(sign_off_expectation_for_spec "$spec_dir")"
  case "$expectation" in
    'not requested')
      printf 'not requested\n'
      ;;
    *)
      sign_off_status="$(spec_sign_off_status "$spec_dir")"
      printf '%s: %s\n' "$expectation" "${sign_off_status:-missing}"
      ;;
  esac
}

sign_off_status_class() {
  local normalized

  normalized="$(normalize_governance_status "$1")"
  case "$normalized" in
    approved|complete|completed|done|accepted|not\ applicable|n/a|not-applicable)
      printf 'approved\n'
      ;;
    rejected|declined|needs\ changes|needs-changes|blocked|failed)
      printf 'blocked\n'
      ;;
    *)
      printf 'pending\n'
      ;;
  esac
}

spec_sign_off_completed() {
  [ "$(sign_off_status_class "$(spec_sign_off_status "$1")")" = 'approved' ]
}

spec_harvest_status() {
  local spec_dir="$1"
  local spec_slug

  spec_slug="$(basename "$spec_dir")"
  if [ -f "$(knowledge_harvest_entry_path "$spec_slug")" ]; then
    printf 'harvested\n'
  elif spec_ready_for_knowledge_harvest "$spec_dir"; then
    printf 'ready\n'
  else
    printf 'pending\n'
  fi
}

create_spec_sign_off_template() {
  local output_file="$1"
  local feature_name="$2"
  local render_date="$3"

  cat > "$output_file" <<EOF
# ${feature_name} - Human Sign-Off

**Status:** PENDING HUMAN REVIEW
**Last Updated:** ${render_date}

## Why This Review Is Required

- This spec sits in a repo profile that requires an explicit human checkpoint
  before implementation proceeds.
- The AI may propose the design, but a named human reviewer must accept or
  reject the risk and scope.

## Review Scope

- Contract and acceptance-test quality
- Compliance and accessibility implications
- Technical design and rollout safety

## Sign-Off

- Human Reviewer:
- Decision Date:
- Decision:
- Notes:
EOF
}

collect_spec_review_failures() {
  local spec_slug="$1"
  local spec_dir="$2"
  local compliance_file="$3"
  local sign_off_file
  local sign_off_status

  if [ ! -f "$compliance_file" ]; then
    printf 'Missing compliance artifact: %s\n' "$(relative_repo_path "$compliance_file")"
  fi

  sign_off_file="$(spec_sign_off_path "$spec_dir")"
  if spec_requires_human_sign_off "$spec_dir"; then
    if [ ! -f "$sign_off_file" ]; then
      printf 'Human sign-off is required before implementation: missing %s\n' "$(relative_repo_path "$sign_off_file")"
      return 0
    fi

    sign_off_status="$(spec_sign_off_status "$spec_dir")"
    case "$(sign_off_status_class "$sign_off_status")" in
      approved)
        ;;
      blocked)
        printf 'Human sign-off is blocking implementation for %s: %s\n' "$spec_slug" "${sign_off_status:-blocked}"
        ;;
      pending)
        printf 'Human sign-off is required before implementation for %s: %s\n' "$spec_slug" "${sign_off_status:-pending}"
        ;;
    esac
  fi
}

collect_repo_spec_governance_failures() {
  local spec_slug=''
  local spec_dir=''
  local compliance_file=''

  while IFS= read -r spec_slug; do
    [ -n "$spec_slug" ] || continue
    spec_dir="$(spec_dir_path "$spec_slug")"
    compliance_file="$(resolved_spec_compliance_impact_path "$spec_dir")"
    collect_spec_review_failures "$spec_slug" "$spec_dir" "$compliance_file"
  done < <(list_specs)
}

spec_ready_for_knowledge_harvest() {
  local spec_dir="$1"

  if ! status_is_complete "$(spec_contract_status "$spec_dir")"; then
    return 1
  fi

  if spec_requires_human_sign_off "$spec_dir" && ! spec_sign_off_completed "$spec_dir"; then
    return 1
  fi

  return 0
}

extract_markdown_section_body() {
  local file_path="$1"
  local heading="$2"

  if [ ! -f "$file_path" ]; then
    return 0
  fi

  awk -v heading="$heading" '
    $0 == "## " heading { in_section = 1; next }
    in_section && /^## / { exit }
    in_section { print }
  ' "$file_path"
}
