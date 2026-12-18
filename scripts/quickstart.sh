#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="435"
SKILL_SLUG="prj-one-on-one-coaching-cadence"
REPO_URL="https://github.com/vbc-official/prj-one-on-one-coaching-cadence.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Cadence & Duration" "Weekly or biweekly schedule (typically 30-45 minutes) and timezone fit."
  printf '  - %s: %s\n' "Direct Report Context" "Role level, tenure, current workload, and stated career goals."
  printf '  - %s: %s\n' "Shared Doc Tool" "Where the running 1:1 agenda and action items will live."
  printf '  - %s: %s\n' "Current Friction" "Whether meetings feel rushed, status-heavy, or awkward."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Shared 1:1 Running Agenda template with pre-meeting prep prompt."
  printf '%s\n' "2. [ ] Time-boxed 30-minute meeting structure."
  printf '%s\n' "3. [ ] Library of 10+ coaching and upward-feedback questions."
  printf '%s\n' "4. [ ] Monthly Career Growth 1:1 check-in template."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
