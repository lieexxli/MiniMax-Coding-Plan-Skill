---
name: minimax
description: MiniMax Coding Plan API integration for web search and image understanding (VLM). Use when the user needs to search the web or analyze images using MiniMax AI services. Supports both search queries and vision-language model analysis.
---

# MiniMax Coding Plan

This skill provides access to MiniMax Coding Plan API for:
1. **Web Search** - Search the internet for current information
2. **Image Understanding (VLM)** - Analyze and describe images

## API Endpoints

- Search: `POST {host}/v1/coding_plan/search`
- VLM: `POST {host}/v1/coding_plan/vlm`

## Configuration

Requires environment variables:
- `MINIMAX_API_KEY` - Your Coding Plan API key
- `MINIMAX_API_HOST` - API host (default: https://api.minimax.chat)

## Usage

### Search
```bash
./scripts/search.sh "search query"
```

Returns JSON with organic results and related searches.

### Image Understanding
```bash
# With URL
./scripts/vlm.sh "describe this image" "https://example.com/image.jpg"

# With local file
./scripts/vlm.sh "what's in this image" "/path/to/image.jpg"
```

Supported formats: JPEG, PNG, WebP (max 20MB)

## Scripts

- `scripts/search.sh` - Execute search queries
- `scripts/vlm.sh` - Analyze images via VLM

Both scripts read configuration from environment variables and output JSON responses.
