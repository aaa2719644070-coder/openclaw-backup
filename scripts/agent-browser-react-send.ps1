# Agent Browser React 表单发送脚本
# 用于 Control UI 等 React 应用的消息发送

param(
    [Parameter(Mandatory=$true)]
    [string]$Message,
    
    [string]$Url = "http://127.0.0.1:18789/chat",
    
    [string]$Session = "agent:researcher:main",
    
    [int]$WaitSeconds = 30
)

# 获取 token
$configPath = "$env:USERPROFILE\.openclaw\openclaw.json"
$token = (Get-Content $configPath | ConvertFrom-Json).gateway.auth.token

# 构建完整 URL
$fullUrl = "${Url}?session=${Session}&token=${token}"

Write-Host "Opening Control UI..." -ForegroundColor Cyan
agent-browser open $fullUrl | Out-Null

Start-Sleep -Milliseconds 500

# Step 1: 用 React 原生 setter 设置值
Write-Host "Setting message value..." -ForegroundColor Cyan
$setScript = @”
const ta = document.querySelector('textarea');
if (!ta) { throw new Error('Textarea not found'); }
const nativeInputValueSetter = Object.getOwnPropertyDescriptor(window.HTMLTextAreaElement.prototype, 'value').set;
nativeInputValueSetter.call(ta, `$Message`);
ta.dispatchEvent(new Event('input', { bubbles: true }));
'Value set successfully';
"@

$result = agent-browser eval $setScript 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Failed to set value: $result" -ForegroundColor Red
    exit 1
}

# Step 2: 触发完整的键盘事件发送
Write-Host "Sending message..." -ForegroundColor Cyan
$sendScript = @”
const input = document.querySelector('textarea');
input.dispatchEvent(new KeyboardEvent('keydown', { key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true }));
input.dispatchEvent(new KeyboardEvent('keypress', { key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true }));
input.dispatchEvent(new KeyboardEvent('keyup', { key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true }));
'Message sent';
"@

$result = agent-browser eval $sendScript 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Failed to send: $result" -ForegroundColor Red
    exit 1
}

Write-Host "Waiting for response (${WaitSeconds}s)..." -ForegroundColor Cyan
Start-Sleep -Seconds $WaitSeconds

Write-Host "Getting snapshot..." -ForegroundColor Cyan
agent-browser snapshot

Write-Host "`nDone!" -ForegroundColor Green
