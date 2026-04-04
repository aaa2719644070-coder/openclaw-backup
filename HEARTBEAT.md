# HEARTBEAT.md - 心跳检查清单

---

## 🔧 Self-Healing Check
```bash
tail -100 /tmp/clawdbot/*.log 2>nul | findstr /i "error fail warn"
```
Fix flow: 查根因 → 尝试修复 → 测试 → 记录 → 更新

## 🎁 Proactive Check
> "What could I build that would surprise my human?"
> Track ideas: `notes/areas/proactive-ideas.md`

## 🧠 Memory Flush（长对话结束）
1. 提取关键决策/任务/教训
2. 写入 `memory/YYYY-MM-DD.md`
3. 更新 MEMORY.md（精华）

## ⚠️ Nothing needs attention → reply `HEARTBEAT_OK`

---
