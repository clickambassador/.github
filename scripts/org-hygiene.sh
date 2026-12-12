#!/usr/bin/env bash
# Applies the organization's standard settings to every repository. Safe to run again: it only sets, never deletes.
# Needs the gh CLI signed in as an organization admin. Run it after creating a repository.
#   issues on, wiki and projects off, squash merge only, delete branch on merge,
#   vulnerability alerts, Dependabot security updates, secret scanning with push protection,
#   and a ruleset on the default branch that blocks force pushes and deletion.
set -euo pipefail
ORG="${1:-clickambassador}"
SETTINGS='{"has_issues":true,"has_wiki":false,"has_projects":false,"allow_squash_merge":true,"allow_merge_commit":false,"allow_rebase_merge":false,"delete_branch_on_merge":true,"security_and_analysis":{"secret_scanning":{"status":"enabled"},"secret_scanning_push_protection":{"status":"enabled"}}}'
RULESET='{"name":"Protect main","target":"branch","enforcement":"active","conditions":{"ref_name":{"include":["~DEFAULT_BRANCH"],"exclude":[]}},"rules":[{"type":"deletion"},{"type":"non_fast_forward"}]}'

gh repo list "$ORG" --limit 500 --json name --jq '.[].name' | sort | while read -r repo; do
  gh api -X PATCH "repos/$ORG/$repo" --input - <<<"$SETTINGS" > /dev/null
  gh api -X PUT "repos/$ORG/$repo/vulnerability-alerts" > /dev/null
  gh api -X PUT "repos/$ORG/$repo/automated-security-fixes" > /dev/null
  if ! gh api "repos/$ORG/$repo/rulesets" --jq '.[].name' | grep -qx "Protect main"; then
    gh api -X POST "repos/$ORG/$repo/rulesets" --input - <<<"$RULESET" > /dev/null
  fi
  echo "ok $repo"
done
