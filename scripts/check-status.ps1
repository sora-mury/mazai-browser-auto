# check-status.ps1
# 检查浏览器连接状态
# 运行方式: .\scripts\check-status.ps1

Write-Host "🔍 [Mazai] 检查浏览器连接状态..." -ForegroundColor Cyan
Write-Host ""

# 1. 检查 Chrome 进程
$ChromeProcesses = Get-Process -Name chrome -ErrorAction SilentlyContinue
if ($ChromeProcesses) {
    $ChromeCount = ($ChromeProcesses | Measure-Object).Count
    Write-Host "✅ Chrome 正在运行 ($ChromeCount 个进程)" -ForegroundColor Green
} else {
    Write-Host "❌ Chrome 未运行" -ForegroundColor Red
    Write-Host "   请运行: .\scripts\setup-profile.ps1 创建的启动脚本" -ForegroundColor Gray
}

# 2. 检查 CDP 端口
$CDPPort = 18801
$Connection = Test-NetConnection -ComputerName 127.0.0.1 -Port $CDPPort -WarningAction SilentlyContinue
if ($Connection.TcpTestSucceeded) {
    Write-Host "✅ CDP 端口 $CDPPort 正在监听（Browser Relay 已连接）" -ForegroundColor Green
} else {
    Write-Host "⚠️  CDP 端口 $CDPPort 未监听" -ForegroundColor Yellow
    Write-Host "   如果需要 Tab 接管功能，请安装 Browser Relay 插件" -ForegroundColor Gray
}

# 3. 检查 Profile 目录
$ProfilePath = "$env:USERPROFILE\.openclaw\browser\profiles\OpenClaw-Auto"
if (Test-Path $ProfilePath) {
    Write-Host "✅ Profile 目录存在: $ProfilePath" -ForegroundColor Green
} else {
    Write-Host "⚠️  Profile 目录不存在" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "📋 快速操作指南：" -ForegroundColor Cyan
Write-Host "   • 启动浏览器 -> 双击 Profile 目录中的启动脚本"
Write-Host "   • 使用 OpenClaw -> 在飞书中发送浏览器控制指令"
Write-Host ""
