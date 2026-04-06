# OpenClaw Repository Tracker (Read-Only Mode)
# Check for updates and write status to file
# The cron job will notify Phoebe to send the message

$repoPath = "C:\Users\iris\Documents\openclaw"
$statusFile = "C:\Users\iris\.openclaw\workspace\logs\openclaw-status.json"
$logFile = "C:\Users\iris\.openclaw\workspace\logs\openclaw-tracker.log"

function Write-Log {
    param([string]$message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logDir = Split-Path $logFile -Parent
    if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
    "[$timestamp] $message" | Out-File $logFile -Append -Encoding UTF8
}

Write-Log "Starting OpenClaw repository check..."

Push-Location $repoPath

# Read-only fetch, does not modify local code
git fetch origin 2>$null

# Check behind status using git status
$status = git status -sb 2>$null
$behindMatch = [regex]::Match($status, 'behind (\d+)')

if (-not $behindMatch.Success) {
    $result = @{
        status = "up_to_date"
        timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        message = "Repository is up to date"
    }
    $result | ConvertTo-Json | Out-File $statusFile -Encoding UTF8
    Write-Log "Repository is up to date"
    Pop-Location
    exit 0
}

$commitCount = [int]$behindMatch.Groups[1].Value

if ($commitCount -eq 0) {
    $result = @{
        status = "up_to_date"
        timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        message = "Repository is up to date"
    }
    $result | ConvertTo-Json | Out-File $statusFile -Encoding UTF8
    Write-Log "Repository is up to date"
    Pop-Location
    exit 0
}

Write-Log "Found $commitCount new commits!"

# Get last 10 commits for preview
$recentCommits = git log HEAD..origin/main --oneline --no-merges -10
$commitsText = $recentCommits -join "`n"

# Write status file for Phoebe to read
$result = @{
    status = "new_commits"
    timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    commitCount = $commitCount
    recentCommits = $recentCommits
    url = "https://github.com/openclaw/openclaw/commits/main"
}

$result | ConvertTo-Json -Depth 10 | Out-File $statusFile -Encoding UTF8

Write-Log "Status written to $statusFile"

Pop-Location
Write-Log "Done"
