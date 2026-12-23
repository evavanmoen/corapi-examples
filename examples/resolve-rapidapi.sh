#!/usr/bin/env bash
set -euo pipefail

: "${RAPIDAPI_KEY:?Set RAPIDAPI_KEY to your RapidAPI app key}"

curl -sS -X POST https://corapi-aeat-nif-cif-vies.p.rapidapi.com/v1/resolve \
  -H 'Content-Type: application/json' \
  -H 'X-RapidAPI-Host: corapi-aeat-nif-cif-vies.p.rapidapi.com' \
  -H "X-RapidAPI-Key: ${RAPIDAPI_KEY}" \
  -d '{
    "country": "ES",
    "tax_id": "A28015865",
    "raw_name": "",
    "raw_address": "gran via 28, madrid"
  }'
echo
