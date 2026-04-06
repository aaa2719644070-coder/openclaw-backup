# OpenClaw Daily Digest
# Analyze recent commits and filter for user-relevant changes

$repoPath = "C:\Users\iris\Documents\openclaw"
$digestFile = "C:\Users\iris\.openclaw\workspace\logs\openclaw-digest.json"
$logFile = "C:\Users\iris\.openclaw\workspace\logs\openclaw-digest.log"

function Write-Log {
    param([string]$message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logDir = Split-Path $logFile -Parent
    if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
    "[$timestamp] $message" | Out-File $logFile -Append -Encoding UTF8
}

# Keywords to prioritize
$highPriority = @("feat", "add", "new", "command", "tool", "support")
$mediumPriority = @("fix", "bug", "patch", "security")
$lowPriority = @("docs", "doc", "readme", "perf", "optimize")

# Keywords to skip
$skipKeywords = @("test", "ci", "lint", "chore", "refactor", "internal", "typing")

Write-Log "Starting OpenClaw digest analysis..."

Push-Location $repoPath

# Fetch latest
git fetch origin 2>$null

# Get commits from last 24 hours
$since = (Get-Date).AddDays(-1).ToString("yyyy-MM-dd")
$commits = git log origin/main --since="$since" --oneline --no-merges 2>$null

if (-not $commits -or $commits.Count -eq 0) {
    Write-Log "No commits in last 24 hours"
    $result = @{
        status = "no_updates"
        timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    }
    $result | ConvertTo-Json | Out-File $digestFile -Encoding UTF8
    Pop-Location
    exit 0
}

Write-Log "Found $($commits.Count) commits"

# Filter and score commits
$filtered = @()
foreach ($commit in $commits) {
    $skip = $false
    $commitLower = $commit.ToLower()
    
    foreach ($kw in $skipKeywords) {
        if ($commitLower -match $kw) {
            $skip = $true
            break
        }
    }
    
    if ($skip) { continue }
    
    $score = 0
    foreach ($kw in $highPriority) {
        if ($commitLower -match $kw) { $score += 3 }
    }
    foreach ($kw in $mediumPriority) {
        if ($commitLower -match $kw) { $score += 2 }
    }
    foreach ($kw in $lowPriority) {
        if ($commitLower -match $kw) { $score += 1 }
    }
    
    if ($score -gt 0) {
        $filtered += @{ commit = $commit; score = $score }
    }
}

# Sort by score and take top 5
$topCommits = $filtered | Sort-Object -Property score -Descending | Select-Object -First 5

if ($topCommits.Count -eq 0) {
    Write-Log "No relevant commits after filtering"
    $result = @{
        status = "no_relevant"
        timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        totalCommits = $commits.Count
    }
    $result | ConvertTo-Json | Out-File $digestFile -Encoding UTF8
    Pop-Location
    exit 0
}

Write-Log "Filtered to $($topCommits.Count) relevant commits"

# Save digest
$commitList = @($topCommits | ForEach-Object { $_.commit })
$result = @{
    status = "has_updates"
    timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    totalCommits = $commits.Count
    relevantCommits = $commitList
}

$result | ConvertTo-Json -Depth 10 | Out-File $digestFile -Encoding UTF8

Pop-Location
Write-Log "Done"
