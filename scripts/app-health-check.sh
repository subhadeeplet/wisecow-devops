#!/bin/bash

URL="https://wisecow.local"
TIMEOUT=10

echo "======================================"
echo "      APPLICATION HEALTH CHECK"
echo "======================================"

echo
echo "Application URL: $URL"
echo "Check Time: $(date)"

HTTP_STATUS=$(curl -k -s -o /dev/null -w "%{http_code}" --max-time "$TIMEOUT" "$URL")

if [[ "$HTTP_STATUS" -ge 200 && "$HTTP_STATUS" -lt 400 ]]; then
    echo "Application Status: HEALTHY"
    echo "HTTP Status Code: $HTTP_STATUS"
    exit 0
else
    echo "Application Status: UNHEALTHY"
    echo "HTTP Status Code: $HTTP_STATUS"
    exit 1
fi