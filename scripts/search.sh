#!/bin/bash
# MiniMax Coding Plan Search Tool
# Usage: ./search.sh "search query"

API_KEY="${MINIMAX_API_KEY:-}"
API_HOST="${MINIMAX_API_HOST:-https://api.minimax.chat}"

if [ -z "$API_KEY" ]; then
    echo '{"error": "MINIMAX_API_KEY environment variable not set"}'
    exit 1
fi

if [ -z "$1" ]; then
    echo '{"error": "Usage: ./search.sh <query>"}'
    exit 1
fi

QUERY="$1"

curl -s -X POST "${API_HOST}/v1/coding_plan/search" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer ${API_KEY}" \
    -d "{\"q\": \"${QUERY}\"}"
