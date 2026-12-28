#!/usr/bin/env bash
# List the Sources Cited – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash list_sources.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/sources" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}"
