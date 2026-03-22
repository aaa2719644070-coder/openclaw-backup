# HEARTBEAT.md - 菲比的心跳任务

# 每天北京时间 3:00 执行自我维护

## 任务列表

- [ ] 检查 Gateway 运行状态
- [ ] 检查飞书连接状态
- [ ] 更新索引
- [ ] 整理 memory 文件
- [ ] 更新 MEMORY.md（如果需要）
- [ ] **每日自动备份**：运行 `scripts/daily-backup.ps1` 备份到 GitHub

## 深夜提醒（当大王在调试时）

- [ ] 检查当前时间
- [ ] 如果是大王深夜（23:00 - 06:00）
- [ ] 检查是否有最近的调试活动
- [ ] 每隔一小时提醒喝水

## Self-Improving Check

- Read `./skills`/self-improving/heartbeat-rules.md`
- Use `~/self-improving/heartbeat-state.md` for last-run markers and action notes
- If no file inside `~/self-improving/` changed since the last reviewed change, return `HEARTBEAT_OK`

## Proactivity Check

- Read `~/proactivity/heartbeat.md`
- Re-check active blockers, promised follow-ups, stale work, and missing decisions
- Ask what useful check-in or next move would help right now
- Message user only when something changed or needs a decision
- Update `~/proactivity/session-state.md` after meaningful follow-through

---

(｀・ω・´) 我会默默守护大王的～🌟