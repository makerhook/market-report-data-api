#!/usr/bin/env bash
# Read a Table or Chart – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash read_table.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/tables/Table%201" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}" \
  --data-urlencode format=json
