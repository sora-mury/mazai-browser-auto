# quick-start.ps1
# Quick Start Guide for Mazai Browser Auto

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Mazai Browser Auto - Quick Start    " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "STEP 1: Create Profile" -ForegroundColor Yellow
Write-Host "  Run: .\scripts\setup-profile.ps1"
Write-Host ""

Write-Host "STEP 2: Launch Chrome" -ForegroundColor Yellow
Write-Host "  Double-click: OpenClaw-Auto Profile folder -> launch script"
Write-Host ""

Write-Host "STEP 3: Login to websites" -ForegroundColor Yellow
Write-Host "  Login to Xiaohongshu, Zhihu, etc. in this Chrome"
Write-Host ""

Write-Host "STEP 4: Use OpenClaw" -ForegroundColor Yellow
Write-Host "  Control browser via Feishu messages"
Write-Host ""

Write-Host "WORKFLOWS:" -ForegroundColor Yellow
Write-Host "  workflows\xiaohongshu-like.ps1    - Xiaohongshu Like"
Write-Host "  workflows\xiaohongshu-comment.ps1 - Xiaohongshu Comment"
Write-Host "  workflows\bilibili-watch.ps1       - Bilibili Watch"
Write-Host ""

Write-Host "TROUBLESHOOTING:" -ForegroundColor Yellow
Write-Host "  Run: .\scripts\check-status.ps1"
Write-Host ""

# Check status
& "$PSScriptRoot\check-status.ps1"
