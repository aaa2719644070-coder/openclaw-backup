# Daily Backup Script for OpenClaw Workspace
# Author: Phibi (IRIS)
# Description: Automatic daily backup to GitHub
# Runs at 6:00 AM every day

# Fix encoding for Chinese characters
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "🌙 OpenClaw Daily Backup Starting..." -ForegroundColor Yellow
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

$workspace = "C:\Users\iris\.openclaw\workspace"
Set-Location $workspace

# Get current date time
$date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$dateShort = Get-Date -Format "yyyy-MM-dd"

Write-Host "📅 Backup date: $date"
Write-Host "📍 Working directory: $workspace"
Write-Host ""

# Check git status
Write-Host "🔍 Checking git status..." -ForegroundColor Yellow
$gitStatus = git status
Write-Host $gitStatus
Write-Host ""

# Add all changes
Write-Host "➕ Adding all changes to git..." -ForegroundColor Yellow
git add -A
Write-Host ""

# Check if there are changes to commit
$gitStatusAfter = git status --porcelain
if (-not $gitStatusAfter) {
    Write-Host "✅ No changes detected since last backup. Exiting." -ForegroundColor Green
    Write-Host ""
    Write-Host "=====================================" -ForegroundColor Cyan
    Write-Host "📝 Backup completed: No changes to backup" -ForegroundColor Green
    Write-Host "=====================================" -ForegroundColor Cyan
    exit 0
}

# Commit changes
$commitMessage = "Auto backup $dateShort - IRIS (Phibi)"
Write-Host "💾 Committing changes: $commitMessage" -ForegroundColor Yellow
git commit -m "$commitMessage"
Write-Host ""

# Push to GitHub
Write-Host "☁️ Pushing to GitHub remote..." -ForegroundColor Yellow
git push origin main 2>&1
$pushExitCode = $LASTEXITCODE
Write-Host ""

if ($pushExitCode -eq 0) {
    Write-Host "✅ Backup completed successfully!" -ForegroundColor Green
    
    # Log to backup history (force UTF-8 encoding)
    Add-Content -Path "backup-log.md" -Value "[$date] ✅ Backup succeeded - $commitMessage" -Encoding UTF8
    Write-Host "📝 Backup logged to backup-log.md" -ForegroundColor Cyan
} else {
    Write-Host "❌ Backup failed! Push exited with code $pushExitCode" -ForegroundColor Red
    
    # Log failure (force UTF-8 encoding)
    Add-Content -Path "backup-log.md" -Value "[$date] ❌ Backup FAILED - Push exit code: $pushExitCode" -Encoding UTF8
    exit 1
}

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "🎉 Daily Backup Complete!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
