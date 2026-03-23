# Install Daily Backup Scheduled Task for Windows
# Author: Phibi (IRIS)
# Description: Install scheduled task that runs daily at 3:00 AM

$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-ExecutionPolicy Bypass -File ""C:\Users\iris\.openclaw\workspace\scripts\daily-backup.ps1"""
$trigger = New-ScheduledTaskTrigger -Daily -At 3:00AM
$principal = New-ScheduledTaskPrincipal -UserId "$env:USERNAME" -LogonType Interactive -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -RunOnlyIfNetworkAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
$task = New-ScheduledTask -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Description "OpenClaw workspace daily backup to GitHub"

# Unregister existing task if it exists
Unregister-ScheduledTask -TaskName "OpenClaw-DailyBackup" -Confirm:$false -ErrorAction SilentlyContinue

# Register the new task
Register-ScheduledTask -TaskName "OpenClaw-DailyBackup" -InputObject $task -User $env:USERNAME

Write-Host "✅ Scheduled task 'OpenClaw-DailyBackup' installed successfully!" -ForegroundColor Green
Write-Host "📅 It will run daily at 3:00 AM" -ForegroundColor Cyan
