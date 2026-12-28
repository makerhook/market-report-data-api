#!/usr/bin/env bash
# List My Reports – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash my_reports.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/reports" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}" \
  --data-urlencode readable_only=true
