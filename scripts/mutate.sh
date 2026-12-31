#!/usr/bin/env bash
# Mutation tests the lines of LectionaryCore/Sources changed since origin/main.
set -euo pipefail
cd "$(dirname "$0")/.."

changed=$(git diff --name-only origin/main -- LectionaryCore/Sources)
untracked=$(git ls-files --others --exclude-standard -- LectionaryCore/Sources)
if [[ -z "$changed$untracked" ]]; then
    echo "mutate: nothing changed under LectionaryCore/Sources since origin/main"
    exit 0
fi

xcmutate run --since origin/main --package LectionaryCore --scheme LectionaryCore \
    --destination 'platform=macOS' --fail-on-survived
