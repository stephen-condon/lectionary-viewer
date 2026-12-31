#!/usr/bin/env bash
# Fails below 85% line coverage of LectionaryCore/Sources.
# Run after `swift test --enable-code-coverage`.
set -euo pipefail
cd "$(dirname "$0")/.."

json=$(swift test --package-path LectionaryCore --show-codecov-path)
jq -r --arg sources "$(pwd -P)/LectionaryCore/Sources/" '
  [.data[].files[] | select(.filename | startswith($sources)) | .summary.lines]
  | "\(map(.covered) | add // 0) \(map(.count) | add // 0)"
' "$json" | {
    read -r covered total
    if ((total == 0)); then
        echo "coverage: no lines found under LectionaryCore/Sources" >&2
        exit 1
    fi
    echo "coverage: $covered of $total lines ($((covered * 100 / total))%), minimum 85%"
    ((covered * 100 >= total * 85))
}
