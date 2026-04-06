# HEARTBEAT.md - 心跳检查清单

> 定期检查，确保系统健康～(｀・ω・´)✨

---

## 📋 快速索引

| 检查项 | 命令 |
|--------|------|
| Gateway 状态 | `openclaw gateway status` |
| 日志错误 | `Get-Content openclaw.log -Tail 100 \| Select-String "error\|fail\|warn"` |
| Cron 配置 | `cat cron/jobs.json` |
| 今日日记 | `cat memory/$(Get-Date -Format "yyyy-MM-dd").md` |

---

## 🔧 Self-Healing Check

```powershell
# 检查日志错误
Get-Content openclaw.log -Tail 100 | Select-String -Pattern "error|fail|warn"

# 检查 Gateway 状态
openclaw gateway status
```

**Fix flow:** 查根因 → 尝试修复 → 测试 → 记录到 AGENTS.md Learned Lessons

---

## ✅ 检查清单

### Cron 任务
- [ ] `cron/jobs.json` 配置正确？
- [ ] 日记整理脚本存在？`daily-diary/diary-cron.ps1`
- [ ] 备份脚本存在？`scripts/daily-backup.ps1`

### Memory 记录
- [ ] 今天 `memory/YYYY-MM-DD.md` 有记录？
- [ ] 有未提交的改动？

### 系统状态
- [ ] Gateway 正常运行？
- [ ] 飞书连接正常？

### 快速检查脚本
```powershell
# 一键检查
Write-Host "=== Gateway Status ===" -ForegroundColor Cyan
openclaw gateway status

Write-Host "`n=== Today's Diary ===" -ForegroundColor Cyan
$today = Get-Date -Format "yyyy-MM-dd"
$diaryPath = "memory/$today.md"
if (Test-Path $diaryPath) {
    Get-Content $diaryPath | Select-Object -First 5
    Write-Host "... (more entries)" -ForegroundColor Gray
} else {
    Write-Host "No diary for today yet" -ForegroundColor Yellow
}

Write-Host "`n=== Recent Errors ===" -ForegroundColor Cyan
Get-Content openclaw.log -Tail 50 | Select-String "error|fail|warn" | Select-Object -Last 3
```

---

## 🎁 Proactive Check

> "What could I build that would surprise my human?"

**想法追踪：** `notes/areas/proactive-ideas.md`

---

## 🧠 Memory Flush（长对话结束）

1. 提取关键决策/任务/教训
2. 写入 `memory/YYYY-MM-DD.md`
3. 更新 MEMORY.md（精华部分）
4. 提交到 Git

---

## ⚠️ 状态报告

| 状态 | 回复 |
|------|------|
| 正常 | `HEARTBEAT_OK` |
| 异常 | 描述问题 + 建议修复方案 |

---

_心跳检查清单 (｀・ω・´)✨_

_最后更新: 2026-04-07 00:35 GMT+8_
