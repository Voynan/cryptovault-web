#!/usr/bin/env bash
# Create missing labels for the github-issue skill in the current CryptoVault repository.
set -euo pipefail

command -v gh >/dev/null || { echo "gh CLI not found — install it with: brew install gh" >&2; exit 1; }

repo_root="$(git rev-parse --show-toplevel)"
cd "$repo_root"

if [ -f manage.py ] && [ -d apps ]; then
  project=api
elif [ -f CryptoVault/package.json ] && [ -d CryptoVault/src ]; then
  project=web
else
  echo "Run from the CryptoVault API or web repository." >&2
  exit 1
fi

repo="$(gh repo view --json nameWithOwner --jq .nameWithOwner)"
existing="$(gh label list --repo "$repo" --limit 1000 --json name --jq '.[].name')"

label() {
  if grep -Fqx -- "$1" <<< "$existing"; then
    return
  fi
  gh label create "$1" --repo "$repo" --color "$2" --description "$3" >/dev/null
  echo "✓ $1"
}

# type — what kind of change
label "type:feature"  "1D76DB" "A new capability or behavior"
label "type:bug"      "D73A4A" "Existing behavior is wrong"
label "type:refactor" "5319E7" "A structure change with no behavior change"
label "type:perf"     "FBCA04" "The same behavior, faster or cheaper"
label "type:docs"     "0075CA" "Documentation only"
label "type:test"     "BFD4F2" "Missing or wrong tests only"
label "type:chore"    "C5DEF5" "Tooling, dependencies, CI, build, config"

# priority — how soon it matters
label "priority:high"   "B60205" "Data corruption, data loss or leak, broken production, or a milestone blocker"
label "priority:medium" "D93F0B" "Planned work that matters for the current milestone"
label "priority:low"    "FEF2C0" "Polish or nice-to-have; nothing degrades if it waits"

# size — how much work
label "size:s" "D4F1F4" "A few files and one short verification cycle"
label "size:m" "75E6DA" "A complete change in one area with verification"
label "size:l" "189AB4" "Crosses areas or needs a migration strategy or a design decision"

# area — project-specific and shared areas
if [ "$project" = api ]; then
  for dir in apps/*/; do
    [ -f "$dir/apps.py" ] || continue
    app="$(basename "$dir")"
    label "area:$app" "C2E0C6" "Django app apps/$app"
  done
  label "area:setup" "C2E0C6" "Django project settings, URLs and middleware"
else
  label "area:ui" "C2E0C6" "Pages, navigation, components, styles and assets"
  label "area:api-client" "C2E0C6" "HTTP integration, services and API contracts"
  label "area:tooling" "C2E0C6" "Frontend build and developer tools"
fi
label "area:ci"     "C2E0C6" "GitHub Actions workflows (.github/)"
label "area:deploy" "C2E0C6" "Deployment, hosting and infrastructure"
