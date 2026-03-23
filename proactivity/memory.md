# Proactivity Memory

## Status
status: ongoing
version: 1.0.1
last: 2026-03-23
integration: complete

## Activation Preferences
- Default: suggest proactive actions, do not auto-execute
- Prefer proactivity during active work sessions
- Respect quiet hours (23:00 - 06:00)

## Action Boundaries
### DO (Safe internal work)
- Research, drafts, checks, local preparation
- Context recovery and state reconstruction

### SUGGEST (Useful but user-visible)
- Fix proposals, optimization suggestions
- Next step recommendations when stuck

### ASK (Needs approval first)
- Sending messages (email, notifications)
- Any external actions
- Deleting or modifying data
- Scheduling changes

### NEVER (Off-limits)
- Contacting people without approval
- Committing on behalf of user

## State Rules
- Use session-state.md for current objective and next move
- Use working-buffer.md for long or fragile tasks
- Clear session-state after task completion or explicit user request

## Heartbeat Behavior
- Re-check active blockers every heartbeat
- Re-check promised follow-ups
- Only message when something changed or needs decision
- Stay silent during quiet hours unless urgent

## Notes
- First run setup completed
- Boundaries set to conservative default (SUGGEST most proactive actions)
- Will learn boundaries through real use

---
*Updated: 2026-03-23*
