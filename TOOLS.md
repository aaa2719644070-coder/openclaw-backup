# TOOLS.md - 工具配置速查表

> 菲比的工具箱，快速查阅～(｀・ω・´)✨

---

## 📑 快速索引

| 场景 | 工具 | 命令 |
|------|------|------|
| 搜网页 | Tavily | `python skills/tavily-search/scripts/tavily_search.py --query "关键词"` |
| 查天气 | wttr.in | `curl wttr.in/Changzhou?format=3` |
| 调小卡 | Agent CLI | `openclaw agent --agent coder --message "任务" --deliver` |
| 调弗弗 | Agent CLI | `openclaw agent --agent researcher --message "任务" --deliver` |
| 抓网页 | web_fetch | `web_fetch url="https://xxx.com"` |
| Gateway 状态 | openclaw | `openclaw gateway status` |

---

## 🔍 搜索工具

### Tavily 搜索（优先使用！）
```bash
python C:\Users\iris\.openclaw\workspace\skills\tavily-search\scripts\tavily_search.py --query "关键词" --max-results 5 --format md
```

### 网页抓取
```bash
# 抓取网页内容（markdown 格式）
web_fetch url="https://xxx.com"
```

### ⚠️ 已知限制
| 工具 | 问题 | 解决方案 |
|------|------|----------|
| web_search | Kimi API 401 不可靠 | 优先用 Tavily |
| memory_search | 需要 Gemini API（大王没有） | 用 grep 替代 |

---

## 🌤️ 天气查询

```bash
# 常州天气（简洁）
curl wttr.in/Changzhou?format=3

# 详细天气
curl wttr.in/Changzhou
```

**⚠️ 禁止用 web_search 查天气！**

---

## 🎬 视频处理

### B 站视频下载 + 转录
```bash
# 1. 下载音频
yt-dlp -x --audio-format mp3 -o "audio.%(ext)s" "B站视频链接"

# 2. 转录
whisper audio.mp3 --model base --language zh

# 3. 结果在 audio.txt
```

---

## 🤖 调用小卡/弗弗

### 通过命令行（牢记！）
```bash
# 调用小卡（代码工程师）
openclaw agent --agent coder --message "任务内容" --deliver

# 调用弗弗（研究员）
openclaw agent --agent researcher --message "任务内容" --deliver
```

### ⚠️ `--deliver` 参数必须加，否则看不到回复！

### 职责分工

| Agent | 名字 | 职责 | 调用场景 |
|-------|------|------|----------|
| coder | 小卡 🔧 | 写代码、修 Bug、技术实现 | 功能开发、脚本编写 |
| researcher | 弗弗 🔍 | 搜资料、调研、整理信息 | 资讯搜索、文献整理 |

---

## 📅 日记相关

### 存放路径
```
C:\Users\iris\Documents\Obsidian Vault\菲比日记\
```

### 命名格式
```
菲比日记-YYYY-MM-DD.md
```

### 重点标注
```markdown
==高亮内容==
```

### cron 任务
```bash
# 查看定时任务
cat cron/jobs.json

# 任务列表：
# - 日记整理：每天 23:59
# - 自动备份：每天 6:00
# - AI 资讯早报：每天 7:30
# - 天气早报：每天 8:00
# - OpenClaw 简报：每天 20:00
```

---

## 🛠️ 常用命令

### OpenClaw 管理
```bash
# Gateway 状态
openclaw gateway status

# 启动 Gateway
openclaw gateway start

# 重启 Gateway
openclaw gateway restart
```

### Git 备份
```bash
git add -A && git commit -m "message" && git push
```

### 查看日志
```powershell
# 最近日志
Get-Content openclaw.log -Tail 100

# 搜索错误
Get-Content openclaw.log | Select-String "error|fail|warn"
```

### 搜索 Memory 文件（替代 memory_search）
```powershell
Get-ChildItem "memory/*.md" -Recurse | ForEach-Object {
    Write-Host "`n=== $($_.Name) ==="
    Get-Content $_.FullName | Select-String "关键词"
}
```

---

## 🔑 凭证位置

所有凭证存储在 `.credentials/`（gitignored）

---

## ⚠️ 已知问题

| 问题 | 解决方案 |
|------|----------|
| web_search 401 错误 | 用 Tavily 替代 |
| memory_search 需要 Gemini API | 用 grep 替代（见上方命令） |
| SVG 中文乱码 | 禁止中文注释 |
| PowerShell emoji 乱码 | 脚本开头加 UTF-8 编码声明 |

---

## 📂 关键文件路径

| 文件 | 路径 |
|------|------|
| 日记 | `C:\Users\iris\Documents\Obsidian Vault\菲比日记\` |
| Memory | `memory/YYYY-MM-DD.md` |
| 长期记忆 | `MEMORY.md` |
| Cron 配置 | `cron/jobs.json` |
| 凭证 | `.credentials/` |

---

_菲比的工具速查表 (｀・ω・´)✨_

_最后更新: 2026-04-07 00:35 GMT+8_
