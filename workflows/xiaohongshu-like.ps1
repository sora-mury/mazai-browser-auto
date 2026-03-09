# xiaohongshu-like.ps1
# 小红书自动点赞工作流
# 运行方式: .\workflows\xiaohongshu-like.ps1
# 
# 功能：
# 1. 打开小红书首页
# 2. 滚动浏览笔记
# 3. 自动点赞前 N 条笔记
# 4. 截图报告结果
#
# 注意：需要先登录小红书！

param(
    [int]$LikeCount = 5,    # 点赞数量
    [int]$ScrollDelay = 2000  # 滚动延迟(毫秒)
)

$TargetUrl = "https://www.xiaohongshu.com/explore"

Write-Host "🌸 [Mazai] 小红书自动点赞工作流" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host "目标: 点赞 $LikeCount 条笔记" -ForegroundColor Yellow
Write-Host ""

# 检查浏览器是否已启动
$ChromeRunning = Get-Process -Name chrome -ErrorAction SilentlyContinue
if (-not $ChromeRunning) {
    Write-Host "❌ Chrome 未运行" -ForegroundColor Red
    Write-Host "请先运行: .\scripts\setup-profile.ps1 创建的启动脚本" -ForegroundColor Gray
    exit 1
}

Write-Host "✅ Chrome 正在运行" -ForegroundColor Green
Write-Host "⏳ 将在小红书中执行自动点赞..." -ForegroundColor Yellow
Write-Host ""
Write-Host "📝 请在飞书中使用以下命令控制浏览器：" -ForegroundColor Cyan
Write-Host "   1. 打开小红书" -ForegroundColor Gray
Write-Host "   2. 给我点赞 $LikeCount 条笔记" -ForegroundColor Gray
Write-Host ""
Write-Host "💡 或者使用 OpenClaw 的 browser 工具手动操作" -ForegroundColor Gray
Write-Host ""

# 以下是自动化脚本模板（需要 Browser Relay 插件支持）
$AutoScript = @"
// 小红书自动点赞脚本
// 在浏览器控制台中执行

(async function() {
    const likeCount = $LikeCount;
    const scrollDelay = $ScrollDelay;
    let liked = 0;
    
    console.log('🚀 开始小红书自动点赞...');
    
    // 等待页面加载
    await new Promise(r => setTimeout(r, 3000));
    
    // 滚动并查找点赞按钮
    for (let i = 0; i < 10 && liked < likeCount; i++) {
        // 查找所有点赞按钮（小红书的点赞图标）
        const likeButtons = document.querySelectorAll('[class*="like"], [class*="heart"]');
        
        for (const btn of likeButtons) {
            try {
                // 检查是否已经点赞（点赞后会有红色心形）
                const isLiked = btn.closest('[class*="item"]')?.querySelector('[class*="liked"]') || 
                               btn.getAttribute('class')?.includes('active');
                
                if (!isLiked && btn.click) {
                    btn.click();
                    liked++;
                    console.log(`❤️ 点赞成功！已点赞 ${liked}/${likeCount}`);
                    
                    if (liked >= likeCount) break;
                    
                    await new Promise(r => setTimeout(r, 500));
                }
            } catch(e) {
                console.log('⚠️ 跳过该按钮');
            }
        }
        
        // 滚动到下一页
        window.scrollBy(0, 800);
        await new Promise(r => setTimeout(r, scrollDelay));
    }
    
    console.log(`✅ 任务完成！共点赞 ${liked} 条笔记`);
    alert(`任务完成！共点赞 ${liked} 条笔记`);
})();
"@

Write-Host "🔧 自动化脚本模板已生成" -ForegroundColor Green
Write-Host "如需自动执行，请在浏览器控制台中粘贴以下代码：" -ForegroundColor Yellow
Write-Host ""
Write-Host $AutoScript -ForegroundColor Gray
Write-Host ""
