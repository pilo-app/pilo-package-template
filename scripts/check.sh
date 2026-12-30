#!/bin/sh
# Checks every package, and that each Template pins the digest its packages have now.
# Usage: scripts/check.sh   (needs the pilo command line in PATH, or set PILO=/path/to/pilo)
set -eu
pilo="${PILO:-pilo}"
cd "$(dirname "$0")/.."
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
failed=0

for dir in packages/*/ templates/*/; do
  "$pilo" pkg check "$dir" || failed=1
done

for dir in packages/*/; do
  name="$(sed -n 's/^name: "\(.*\)"$/\1/p' "$dir/action.yaml")"
  digest="$("$pilo" pkg pack "$dir" "$work/package.tgz")"
  for template in templates/*/template.yaml; do
    grep -q "package: \"$name\"" "$template" || continue
    if ! grep -q "$digest" "$template"; then
      echo "$template: set the digest of $name to $digest"
      failed=1
    fi
  done
done
exit "$failed"
