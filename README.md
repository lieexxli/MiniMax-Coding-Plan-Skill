> **Note:** This project is adapted from the [MiniMax Coding Plan MCP](https://github.com/MiniMax-AI/MiniMax-Coding-Plan-MCP), transformed into a skill format.

# MiniMax Coding Plan Skill

MiniMax AI search and image understanding skill.

## Features

- 🔍 **Web Search** - Search the web for current information
- 🖼️ **Image Understanding** - Analyze images using vision-language models

## Setup

1. Get your API key from [MiniMax Platform](https://platform.minimaxi.com/)
2. Set environment variables:
```bash
export MINIMAX_API_KEY="your-api-key"
export MINIMAX_API_HOST="https://api.minimax.chat"
```

## Usage

```bash
# Search
./scripts/search.sh "your query"

# Image analysis (URL or local file)
./scripts/vlm.sh "describe this image" "https://example.com/image.jpg"
./scripts/vlm.sh "what's in this image" "/path/to/local.jpg"
```

## API Reference

| Endpoint | Description |
|----------|-------------|
| `/v1/coding_plan/search` | Web search |
| `/v1/coding_plan/vlm` | Image understanding |

## License

MIT
