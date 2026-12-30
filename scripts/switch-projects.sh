#!/usr/bin/env bash
# Usage: bash scripts/switch-project.sh NEW_PROJECT_ID
set -euo pipefail

NEW="${1:?Give the new project ID}"
OLD=$(awk '/projectID:/ {print $2; exit}' gitops-config/external-secrets/secret-store.yaml)

git grep -l "$OLD" -- gitops-config | xargs sed -i "s/$OLD/$NEW/g"

echo "Replaced $OLD with $NEW. Check with: git diff"
