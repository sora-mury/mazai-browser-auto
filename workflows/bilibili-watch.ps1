# bilibili-watch.ps1
# B站自动观看/养号工作流
# 运行方式: .\workflows\bilibili-watch.ps1
#
# 功能：
# 1. 打开B站首页
# 2. 自动浏览推荐视频
# 3. 模拟观看行为（提升活跃度）

param(
    [int]$WatchCount = 10,   # 观看视频数量
    [int]$WatchDuration = 15  # 每个视频观看时长(秒)
)

$TargetUrl = "https://www.bilibili.com"

Write-Host "📺 [Mazai] B站自动观看工作流" -ForegroundColor Cyan
Write-Host "==============================" -ForegroundColor Cyan
Write-Host "目标: 观看 $WatchCount 个视频，每个 $WatchDuration 秒" -ForegroundColor Yellow
Write-Host ""

# 检查浏览器
$ChromeRunning = Get-Process -Name chrome -ErrorAction SilentlyContinue
if (-not $ChromeRunning) {
    Write-Host "❌ Chrome 未运行" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Chrome 正在运行" -ForegroundColor Green
Write-Host ""

$AutoScript = @"
// B站自动观看脚本
const watchCount = $WatchCount;
const watchDuration = $WatchDuration; // 秒

(async function() {
    console.log('🚀 开始B站自动养号...');
    
    await new Promise(r => setTimeout(r, 3000));
    
    let watched = 0;
    
    for (let i = 0; i < watchCount; i++) {
        // 查找推荐视频
        const videoCards = document.querySelectorAll('.video-card, .bili-video-card');
        
        if (videoCards.length > 0) {
            const randomVideo = videoCards[Math.floor(Math.random() * videoCards.length)];
            randomVideo.click();
            
            console.log(`▶️  正在观看第 ${watched + 1} 个视频...`);
            
            // 等待视频播放
            await new Promise(r => setTimeout(r, watchDuration * 1000));
            
            // 返回首页
            window.history.back();
            await new Promise(r => setTimeout(r, 2000));
            
            watched++;
        }
        
        // 滚动加载更多
        window.scrollBy(0, 500);
        await new Promise(r => setTimeout(r, 1000));
    }
    
    console.log(`✅ 任务完成！共观看 ${watched} 个视频`);
    alert(`任务完成！共观看 ${watched} 个视频`);
})();
"@

Write-Host "📝 自动化脚本已生成" -ForegroundColor Green
Write-Host "在飞书中使用 browser 工具控制，或在浏览器控制台执行脚本" -ForegroundColor Gray
