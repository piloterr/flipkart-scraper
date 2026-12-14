#!/usr/bin/env bash
# Flipkart Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/flipkart/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.flipkart.com/apple-iphone-15-black-128-gb/p/itm6ac6485515ae4
