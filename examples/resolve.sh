#!/usr/bin/env bash
set -euo pipefail

: "${CORAPI_KEY:?Set CORAPI_KEY to your corapi API key}"

curl -sS -X POST https://api.corapi.dev/v1/resolve \
  -H 'Content-Type: application/json' \
  -H "X-API-Key: ${CORAPI_KEY}" \
  -d '{
    "country": "ES",
    "tax_id": "A28015865",
    "raw_name": "",
    "raw_address": "gran via 28, madrid"
  }'
echo
