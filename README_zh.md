> **说明：** 本项目改编自 [MiniMax Coding Plan MCP](https://github.com/MiniMax-AI/MiniMax-Coding-Plan-MCP)，转换为 skill 格式。

# MiniMax Coding Plan Skill

MiniMax AI 搜索与图片理解 skill。

## 功能

- 🔍 **网络搜索** - 搜索互联网获取最新信息
- 🖼️ **图片理解** - 使用视觉语言模型分析图片

## 配置

1. 从 [MiniMax 平台](https://platform.minimaxi.com/) 获取 API Key
2. 设置环境变量：
```bash
export MINIMAX_API_KEY="你的API密钥"
export MINIMAX_API_HOST="https://api.minimax.chat"
```

## 使用

```bash
# 搜索
./scripts/search.sh "搜索关键词"

# 图片分析（支持 URL 或本地文件）
./scripts/vlm.sh "描述这张图片" "https://example.com/image.jpg"
./scripts/vlm.sh "这张图片里有什么" "/path/to/local.jpg"
```

## API 接口

| 端点 | 说明 |
|------|------|
| `/v1/coding_plan/search` | 网络搜索 |
| `/v1/coding_plan/vlm` | 图片理解 |

## 许可证

MIT
