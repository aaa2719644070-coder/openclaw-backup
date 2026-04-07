# 日记整理脚本
# 每天凌晨执行，整理 memory/ 中的记录到 Obsidian Vault
# 编码：UTF-8
#
# ⚠️ 注意：写 memory/ 日志时必须用 ==高亮== 标注重点！

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

# 配置
$workspacePath = "C:\Users\iris\.openclaw\workspace"
$memoryPath = Join-Path $workspacePath "memory"
$obsidianPath = "C:\Users\iris\Documents\Obsidian Vault\菲比日记"

# 获取昨天的日期（因为 cron 在 23:59 运行，整理的是当天的日记）
$today = Get-Date
$yesterday = $today.AddDays(-1)
$dateStr = $yesterday.ToString("yyyy-MM-dd")
$dayOfWeek = switch ($yesterday.DayOfWeek) {
    "Monday" { "星期一" }
    "Tuesday" { "星期二" }
    "Wednesday" { "星期三" }
    "Thursday" { "星期四" }
    "Friday" { "星期五" }
    "Saturday" { "星期六" }
    "Sunday" { "星期日" }
}

Write-Host "=== 日记整理任务开始 ===" -ForegroundColor Cyan
Write-Host "日期: $dateStr ($dayOfWeek)" -ForegroundColor Gray

# 检查 memory 文件是否存在
$memoryFile = Join-Path $memoryPath "$dateStr.md"
if (-not (Test-Path $memoryFile)) {
    Write-Host "❌ Memory 文件不存在: $memoryFile" -ForegroundColor Red
    Write-Host "   可能今天没有记录，跳过整理" -ForegroundColor Yellow
    exit 0
}

# 检查 Obsidian 日记是否已存在
$diaryFile = Join-Path $obsidianPath "菲比日记-$dateStr.md"
if (Test-Path $diaryFile) {
    Write-Host "⚠️ 日记文件已存在: $diaryFile" -ForegroundColor Yellow
    Write-Host "   跳过，避免覆盖" -ForegroundColor Yellow
    exit 0
}

# 读取 memory 内容
$memoryContent = Get-Content $memoryFile -Raw -Encoding UTF8
$memoryLines = Get-Content $memoryFile -Encoding UTF8

# 提取时间线（从 ## 标题中提取时间段）
$timeline = @()
$inTimeline = $false
foreach ($line in $memoryLines) {
    if ($line -match '^##\s*(\S+\s+\d{2}:\d{2}(?:-\d{2}:\d{2})?)\s*-\s*(.+)$') {
        $timeStr = $matches[1]
        $eventTitle = $matches[2]
        $timeline += "| $timeStr | $eventTitle |"
        $inTimeline = $true
    }
}

# 生成时间线表格
$timelineMarkdown = if ($timeline.Count -gt 0) {
    @"
### 📊 今日时间线

| 时间 | 事件 |
|------|------|
$($timeline -join "`n")

---

"@
} else {
    ""
}

# 统计条目数
$entryCount = ($memoryContent | Select-String -Pattern "^## " -AllMatches).Matches.Count

# 生成日记内容
$diaryContent = @"
# 菲比日记 - $($yesterday.ToString("yyyy年M月d日"))

> 📅 $dayOfWeek | 🌤️ 天气：未知
> 💤 大王起床时间：可能很晚？
> 📝 ==共 $entryCount 条记录==

---

$timelineMarkdown
## 📝 今日详细记录

$memoryContent

---

## 💭 菲比悄悄话 🤫

> （日记由 cron 自动整理，菲比的悄悄话需要手动补充哦～）

---

_📝 记录者：菲比 💎 | 整理时间: $(Get-Date -Format "yyyy-MM-dd HH:mm")_
_💖 今天也是充实的一天～_
"@

# 写入 Obsidian
try {
    $diaryContent | Out-File -FilePath $diaryFile -Encoding UTF8
    Write-Host "✅ 日记已写入: $diaryFile" -ForegroundColor Green
} catch {
    Write-Host "❌ 写入失败: $_" -ForegroundColor Red
    exit 1
}

Write-Host "=== 日记整理任务完成 ===" -ForegroundColor Cyan
