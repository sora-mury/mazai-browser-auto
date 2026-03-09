# setup-profile.ps1
# Create persistent browser Profile directory
# Run: .\scripts\setup-profile.ps1

$ProfileName = "OpenClaw-Auto"
$BasePath = "$env:USERPROFILE\.openclaw\browser\profiles"

Write-Host "[Mazai] Initializing browser automation environment..." -ForegroundColor Cyan

# 1. Create Profile directory
$ProfilePath = Join-Path $BasePath $ProfileName
if (-not (Test-Path $ProfilePath)) {
    Write-Host "Creating Profile directory: $ProfilePath" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $ProfilePath -Force | Out-Null
    Write-Host "Profile directory created" -ForegroundColor Green
} else {
    Write-Host "Profile directory already exists: $ProfilePath" -ForegroundColor Green
}

# 2. Create Chrome launch script
$ChromeShortcutPath = Join-Path $ProfilePath "Launch-OpenClaw-Chrome.bat"
$ChromeExe = "C:\Program Files\Google\Chrome\Application\chrome.exe"
if (-not (Test-Path $ChromeExe)) {
    $ChromeExe = "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
}

$BatchContent = @"
@echo off
REM OpenClaw Chrome Launcher
start "" "$ChromeExe" --profile-directory="$ProfileName" --remote-debugging-port=18801
echo Chrome started with Profile: $ProfileName
pause
"@

Set-Content -Path $ChromeShortcutPath -Value $BatchContent -Encoding UTF8
Write-Host "Chrome launch script created: $ChromeShortcutPath" -ForegroundColor Green

# 3. Show instructions
Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Run: $ChromeShortcutPath"
Write-Host "  2. Login to websites (Xiaohongshu, Zhihu, etc.)"
Write-Host "  3. Close Chrome (don't logout)"
Write-Host ""
Write-Host "Using OpenClaw:" -ForegroundColor Yellow
Write-Host "  profile: 'chrome' - Control your Chrome"
Write-Host ""
Write-Host "Tip: Login once, next time it auto-inherits login state" -ForegroundColor Gray
