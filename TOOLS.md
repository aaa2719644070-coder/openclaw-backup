# TOOLS.md - 工具配置速查表

> 菲比的工具箱，快速查阅～

---

## 🔍 搜索工具

### Tavily 搜索（优先使用！）
```bash
python C:\Users\iris\.openclaw\workspace\skills\tavily-search\scripts\tavily_search.py --query "关键词" --max-results 5 --format md
```
**注意：** web_search（Kimi API）不可靠，优先用 Tavily

### 网页抓取
```bash
# 抓取网页内容
web_fetch url="https://xxx.com"
```

---

## 🌤️ 天气查询

```bash
# 常州天气
curl wttr.in/Changzhou?format=3

# 详细天气
curl wttr.in/Changzhou
```
**注意：** 禁止用 web_search 查天气！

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

⚠️ **`--deliver` 参数必须加，否则看不到回复！**

### 职责分工
| Agent | 职责 | 调用场景 |
|-------|------|--------|
| 小卡 | 写代码、修 Bug、技术实现 | 功能开发、脚本编写 |
| 弗弗 | 搜资料、调研、整理信息 | 资讯搜索、文献整理 |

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
```
==高亮内容==
```

### cron 任务
```bash
# 查看定时任务
cat cron/jobs.json

# 日记整理任务：每天 23:59
# 备份任务：每天 6:00
```

---

## 🛠️ 常用命令

### OpenClaw 状态
```bash
openclaw gateway status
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

---

## 🔑 凭证位置

所有凭证存储在 `.credentials/`（gitignored）

---

## ⚠️ 已知问题

| 问题 | 解决方案 |
|------|----------|
| web_search 401 错误 | 用 Tavily 替代 |
| SVG 中文乱码 | 禁止中文注释 |
| PowerShell emoji 乱码 | 脚本开头加 UTF-8 编码声明 |

---

_菲比的工具速查表 (｀・ω・´)✨_
