#!/usr/bin/env bash
set -euo pipefail

curl -sS -X POST https://api.corapi.dev/v1/demo/resolve \
  -H 'Content-Type: application/json' \
  -d '{"country":"ES","tax_id":"A28015865"}'
echo
