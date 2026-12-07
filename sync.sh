#!/usr/bin/env bash
# Clone missing k8sdockside repos and pull existing ones into this folder.
# Usage: ./sync.sh            (uses gh CLI to discover repos in the org)
set -euo pipefail
ORG="${ORG:-k8sdockside}"
SELF="workspace"
cd "$(dirname "$0")"

if command -v gh >/dev/null 2>&1; then
  repos=$(gh repo list "$ORG" --limit 500 --no-archived --json name -q '.[].name' | sort)
else
  repos=$(curl -fsSL "https://api.github.com/orgs/$ORG/repos?per_page=100" \
    | grep -o '"name": *"[^"]*"' | sed 's/.*"\([^"]*\)"$/\1/' | sort)
fi

fail=0
for r in $repos; do
  [ "$r" = "$SELF" ] && continue
  if [ -d "$r/.git" ]; then
    printf '%-22s ' "$r"; git -C "$r" pull --ff-only -q && echo "pulled" || { echo "PULL FAILED"; fail=1; }
  else
    printf '%-22s ' "$r"; git clone -q "git@github.com:$ORG/$r.git" "$r" && echo "cloned" || { echo "CLONE FAILED"; fail=1; }
  fi
done
exit $fail
