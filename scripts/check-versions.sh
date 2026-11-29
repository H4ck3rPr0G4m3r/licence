#!/usr/bin/env bash
# Enforces VERSIONING.md:
#   1. The root LICENSE.md is identical to the newest versions/vX.Y/LICENSE.md.
#   2. Published versions are never modified or deleted (only checked when
#      a base ref is given, e.g. in a pull request).
# Usage: scripts/check-versions.sh [base-ref]
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0

latest=$(find versions -mindepth 1 -maxdepth 1 -type d -name 'v*' \
  | sed 's|versions/v||' | sort -t. -k1,1n -k2,2n | tail -n1)
if [[ -z "$latest" ]]; then
  echo "::error::No versions found under versions/"; exit 1
fi
echo "Latest version: v$latest"

if ! cmp -s LICENSE.md "versions/v$latest/LICENSE.md"; then
  echo "::error file=LICENSE.md::LICENSE.md differs from versions/v$latest/LICENSE.md"
  fail=1
fi

if ! grep -q "LicenseRef-NPZ-SL-$latest\`" "versions/v$latest/LICENSE.md"; then
  echo "::error file=versions/v$latest/LICENSE.md::Identifier LicenseRef-NPZ-SL-$latest not found"
  fail=1
fi

if ! grep -q "^## \[$latest\]" CHANGELOG.md; then
  echo "::error file=CHANGELOG.md::No CHANGELOG entry for $latest"
  fail=1
fi

if [[ $# -ge 1 ]]; then
  base="$1"
  changed=$(git diff --name-status --diff-filter=MDR "$base"...HEAD -- versions/ || true)
  if [[ -n "$changed" ]]; then
    echo "::error::Published licence versions are immutable. Release a new version instead:"
    echo "$changed"
    fail=1
  fi
fi

[[ $fail -eq 0 ]] && echo "All licence version checks passed."
exit $fail
