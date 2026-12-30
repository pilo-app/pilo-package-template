#!/bin/sh
# Publishes every package, then every Template. A version that is already published is skipped.
# Usage: scripts/publish.sh <key-file>
# Needs PILO_PUBLISH_TOKEN. PILO_HUB_URL defaults to https://pilo.app.
set -eu
pilo="${PILO:-pilo}"
key="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
export PILO_HUB_URL="${PILO_HUB_URL:-https://pilo.app}"
cd "$(dirname "$0")/.."

for dir in packages/*/ templates/*/; do
  if ! out="$("$pilo" pkg publish "$key" "$dir" 2>&1)"; then
    case "$out" in
      *"already published"*) echo "$dir: already published" ;;
      *) echo "$dir: $out" >&2; exit 1 ;;
    esac
  else
    echo "$out"
  fi
done
