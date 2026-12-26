#!/usr/bin/env bash
# Locks the repository down, makes it public, then turns on the Pages preview.
# Run from a clone, with the GitHub CLI signed in as the repository owner.
# Safe to re-run. Re-run at least every six months to renew the interaction limit.
#
#   bash .github/guardrails.sh
#
# To go private again:
#   gh repo edit levicherrin/southern-promiseland-site --visibility private --accept-visibility-change-consequences
set -euo pipefail

REPO="levicherrin/southern-promiseland-site"
API="repos/${REPO}"
FAILED=()

cd "$(dirname "$0")/.."

# must: stop here if it fails. Everything before "make public" is a must.
must() {
  local label="$1"; shift
  if "$@" >/dev/null; then echo "ok    ${label}"; else echo "STOP  ${label}. The repository was not made public by this run."; exit 1; fi
}
# try: keep going, and list the failure at the end.
try() {
  local label="$1"; shift
  if "$@" >/dev/null; then echo "ok    ${label}"; else echo "FAIL  ${label}"; FAILED+=("${label}"); fi
}
put_json()   { gh api -X "$1" "$2" --input - <<<"$3"; }
ruleset() { # name, JSON. Updates the ruleset if it already exists.
  local id
  id="$(gh api "${API}/rulesets" --jq ".[] | select(.name == \"$1\") | .id")" || return 1
  if [ -n "${id}" ]; then put_json PUT "${API}/rulesets/${id}" "$2"; else put_json POST "${API}/rulesets" "$2"; fi
}
pages() {
  gh api "${API}/pages" 2>/dev/null || gh api -X POST "${API}/pages" -f build_type=workflow
}

echo "Before going public"
must "signed in as the owner" test "$(gh api user --jq .login)" = "${REPO%%/*}"
must "only collaborators can open pull requests; issues, projects and wiki off" \
  gh api -X PATCH "${API}" -F has_issues=false -F has_projects=false -F has_wiki=false \
  -F delete_branch_on_merge=true -f pull_request_creation_policy=collaborators_only
must "actions must be on the allow list and pinned to a commit" \
  gh api -X PUT "${API}/actions/permissions" -F enabled=true -f allowed_actions=selected -F sha_pinning_required=true
must "only GitHub's own actions are on the allow list" \
  gh api -X PUT "${API}/actions/permissions/selected-actions" -F github_owned_allowed=true -F verified_allowed=false
must "workflow token is read-only and can't approve pull requests" \
  gh api -X PUT "${API}/actions/permissions/workflow" -f default_workflow_permissions=read -F can_approve_pull_request_reviews=false

echo; echo "Going public"
if [ "$(gh api "${API}" --jq .private)" = "true" ]; then
  must "repository is public" gh repo edit "${REPO}" --visibility public --accept-visibility-change-consequences
  sleep 20 # GitHub briefly locks the repository after a visibility change
else
  echo "ok    repository is already public"
fi

echo; echo "After going public"
try "secret scanning and push protection" put_json PATCH "${API}" \
  '{"security_and_analysis":{"secret_scanning":{"status":"enabled"},"secret_scanning_push_protection":{"status":"enabled"}}}'
try "main can't be deleted or force-pushed" ruleset protect-main \
  '{"name":"protect-main","target":"branch","enforcement":"active","conditions":{"ref_name":{"include":["~DEFAULT_BRANCH"],"exclude":[]}},"rules":[{"type":"deletion"},{"type":"non_fast_forward"}]}'
try "release tags can't be moved or deleted" ruleset protect-release-tags \
  '{"name":"protect-release-tags","target":"tag","enforcement":"active","conditions":{"ref_name":{"include":["refs/tags/v*"],"exclude":[]}},"rules":[{"type":"deletion"},{"type":"update"}]}'
try "published releases are immutable" gh api -X PUT "${API}/immutable-releases"
try "outside contributors' workflows always need approval" \
  gh api -X PUT "${API}/actions/permissions/fork-pr-contributor-approval" -f approval_policy=all_external_contributors
try "only collaborators can comment, for six months" \
  gh api -X PUT "${API}/interaction-limits" -f limit=collaborators_only -f expiry=six_months
try "Dependabot alerts" gh api -X PUT "${API}/vulnerability-alerts"
try "Dependabot security fixes" gh api -X PUT "${API}/automated-security-fixes"
try "code scanning" gh api -X PATCH "${API}/code-scanning/default-setup" -f state=configured

echo; echo "Preview"
try "GitHub Pages builds from Actions" pages
try "preview deploys are on" gh variable set PAGES_PREVIEW --repo "${REPO}" --body true
try "preview build started" gh workflow run site.yaml --repo "${REPO}" --ref main

echo; echo "Check"
gh api "${API}" --jq '"visibility: " + .visibility + "\npull requests: " + .pull_request_creation_policy' || true
gh api "${API}/collaborators" --jq '.[] | "access: " + .login + " (" + .role_name + ")"' || true
gh api "${API}/keys" --jq '"deploy keys: " + (length | tostring)' || true
gh api "${API}/hooks" --jq '"webhooks: " + (length | tostring)' || true
[ "$(gh api user --jq .two_factor_authentication 2>/dev/null)" = "true" ] && echo "two-factor sign-in: on" || echo "two-factor sign-in: couldn't confirm, check github.com/settings/security"
[ -f site/package-lock.json ] || echo "lockfile: missing. In site/ run: npm install --package-lock-only, then commit and push package-lock.json"

if [ "${#FAILED[@]}" -gt 0 ]; then
  printf '\nDid not apply:\n'; printf '  %s\n' "${FAILED[@]}"; exit 1
fi
printf '\nAll set. Preview: https://%s.github.io/%s/\n' "${REPO%%/*}" "${REPO##*/}"
