#!/usr/bin/env bash

manifest_has_operating_profile() {
  local wanted="$1"

  if ! manifest_is_valid; then
    return 1
  fi

  manifest_operating_profiles | grep -Fxq "$wanted"
}

profile_runs_compliance_report() {
  manifest_has_operating_profile 'product-app' || manifest_has_operating_profile 'compliance-heavy'
}

profile_runs_spec_governance_checks() {
  manifest_has_operating_profile 'product-app' || manifest_has_operating_profile 'compliance-heavy'
}

research_profile_note_needed() {
  local changed_files

  if ! manifest_has_operating_profile 'research-heavy'; then
    return 1
  fi

  changed_files="$(working_tree_changed_files)"
  if [ -z "$changed_files" ]; then
    return 1
  fi

  if printf '%s\n' "$changed_files" | grep -Eq '^docs/notes/'; then
    return 1
  fi

  return 0
}

run_operating_profile_checks() {
  local trigger="${1:-verify}"
  local printed_heading='no'
  local governance_failures=''
  local exit_code=0

  if ! manifest_is_valid; then
    return 0
  fi

  if profile_runs_compliance_report; then
    echo
    echo '== Operating Profile Checks =='
    printed_heading='yes'
    printf 'Trigger: %s\n' "$trigger"
    if [ -x "$(repo_root)/core/scripts/compliance-report" ]; then
      echo 'Running compliance readiness report for the selected operating profiles...'
      "$(repo_root)/core/scripts/compliance-report"
    else
      echo 'Compliance reporting is not installed in this slim template; skipping. Add core/scripts/compliance-report from the upstream template if your team needs it.'
    fi
  fi

  if research_profile_note_needed; then
    if [ "$printed_heading" != 'yes' ]; then
      echo
      echo '== Operating Profile Checks =='
      printf 'Trigger: %s\n' "$trigger"
    fi
    echo 'Research-heavy profile reminder: capture investigation context in docs/notes/ when implementation decisions changed.'
  fi

  if profile_runs_spec_governance_checks; then
    governance_failures="$(collect_repo_spec_governance_failures)"
    if [ -n "$governance_failures" ]; then
      if [ "$printed_heading" != 'yes' ]; then
        echo
        echo '== Operating Profile Checks =='
        printf 'Trigger: %s\n' "$trigger"
        printed_heading='yes'
      fi
      echo 'Spec governance findings:'
      printf '%s\n' "$governance_failures" | sed 's/^/- /'

      if sign_off_required_for_repo; then
        echo 'Compliance-heavy profile blocks verification until required human sign-off is complete.'
        exit_code=1
      elif manifest_has_operating_profile 'product-app'; then
        echo 'Product-app profile expects feature-level compliance artifacts to exist before verification passes.'
        exit_code=1
      fi
    fi
  fi

  return "$exit_code"
}
