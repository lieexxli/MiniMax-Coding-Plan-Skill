#!/bin/bash
# MiniMax Coding Plan VLM Tool
# Usage: ./vlm.sh "prompt" "image_url_or_path"

API_KEY="${MINIMAX_API_KEY:-}"
API_HOST="${MINIMAX_API_HOST:-https://api.minimax.chat}"

if [ -z "$API_KEY" ]; then
    echo '{"error": "MINIMAX_API_KEY environment variable not set"}'
    exit 1
fi

if [ -z "$1" ] || [ -z "$2" ]; then
    echo '{"error": "Usage: ./vlm.sh <prompt> <image_url_or_path>"}'
    exit 1
fi

PROMPT="$1"
IMAGE_INPUT="$2"

# Check if input is URL or local file
if [[ "$IMAGE_INPUT" =~ ^https?:// ]]; then
    IMAGE_URL="$IMAGE_INPUT"
else
    # Local file - convert to base64
    if [ ! -f "$IMAGE_INPUT" ]; then
        echo "{\"error\": \"Image file not found: ${IMAGE_INPUT}\"}"
        exit 1
    fi
    MIME_TYPE=$(file -b --mime-type "$IMAGE_INPUT")
    BASE64_DATA=$(base64 -w 0 "$IMAGE_INPUT")
    IMAGE_URL="data:${MIME_TYPE};base64,${BASE64_DATA}"
fi

curl -s -X POST "${API_HOST}/v1/coding_plan/vlm" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer ${API_KEY}" \
    -d "{\"prompt\": \"${PROMPT}\", \"image_url\": \"${IMAGE_URL}\"}"
