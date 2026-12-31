#!/usr/bin/env bash
# Format, lint, unit tests and coverage.
set -euo pipefail
cd "$(dirname "$0")/.."

swift format lint --strict --recursive LectionaryCore App
swiftlint lint --strict
swift test --package-path LectionaryCore --enable-code-coverage
scripts/coverage.sh
