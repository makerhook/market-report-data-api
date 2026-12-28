#!/usr/bin/env bash
# List Tables and Charts – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash list_tables.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/tables" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}" \
  --data-urlencode limit=20
