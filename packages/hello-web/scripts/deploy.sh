#!/bin/sh
# Starts the page, waits until it answers, and reports its address.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
echo "url=http://${HELLO_BIND:-127.0.0.1}:${HELLO_PORT:-8080}" >"$PILO_OUTPUT"
