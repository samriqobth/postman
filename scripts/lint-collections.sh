#!/usr/bin/env sh
set -eu

node ./scripts/validate-collections.js

if ! command -v postman >/dev/null 2>&1; then
  echo "Postman CLI is required for v3 YAML schema lint." >&2
  exit 1
fi

for collection in ./postman/collections/*/; do
  [ -d "$collection" ] || continue
  echo "Linting $(basename "$collection")..."
  postman collection lint "$collection" --fail-severity error
done
