# xiaohongshu-comment.ps1
# 小红书自动评论工作流
# 运行方式: .\workflows\xiaohongshu-comment.ps1 -Content "评论内容"
#
# 功能：
# 1. 打开小红书首页
# 2. 滚动找到目标笔记
# 3. 输入评论内容
# 4. 提交评论

param(
    [Parameter(Mandatory=$false)]
    [string]$Content = "写的真好，支持一下👍",  # 评论内容
    
    [Parameter(Mandatory=$false)]
    [int]$CommentCount = 1    # 评论数量
)

$TargetUrl = "https://www.xiaohongshu.com/explore"

Write-Host "🌸 [Mazai] 小红书自动评论工作流" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host "评论内容: $Content" -ForegroundColor Yellow
Write-Host "评论数量: $CommentCount" -ForegroundColor Yellow
Write-Host ""

# 检查浏览器
$ChromeRunning = Get-Process -Name chrome -ErrorAction SilentlyContinue
if (-not $ChromeRunning) {
    Write-Host "❌ Chrome 未运行" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Chrome 正在运行" -ForegroundColor Green
Write-Host ""
Write-Host "📝 请在飞书中使用以下命令：" -ForegroundColor Cyan
Write-Host "   打开小红书，然后评论: $Content" -ForegroundColor Gray
Write-Host ""

# 自动化脚本模板
$AutoScript = @"
// 小红书自动评论脚本
const commentContent = "$Content";
const commentCount = $CommentCount;

(async function() {
    console.log('🚀 开始小红书自动评论...');
    
    await new Promise(r => setTimeout(r, 3000));
    
    let commented = 0;
    
    // 查找评论按钮并点击
    for (let i = 0; i < 10 && commented < commentCount; i++) {
        // 查找评论入口（通常在笔记下方）
        const commentButtons = document.querySelectorAll('[class*="comment"]');
        
        for (const btn of commentButtons) {
            try {
                // 点击评论按钮
                btn.click();
                await new Promise(r => setTimeout(r, 1000));
                
                // 查找评论输入框
                const input = document.querySelector('textarea, input[class*="comment"]');
                if (input) {
                    input.value = commentContent;
                    input.dispatchEvent(new Event('input', {bubbles: true}));
                    
                    // 查找发送按钮
                    const sendBtn = document.querySelector('[class*="send"], [class*="publish"]');
                    if (sendBtn) {
                        sendBtn.click();
                        commented++;
                        console.log(`💬 评论成功！已评论 ${commented}/${commentCount}`);
                    }
                }
                
                // 点击其他地方关闭评论框
                document.body.click();
                await new Promise(r => setTimeout(r, 500));
                
            } catch(e) {
                console.log('⚠️ 跳过');
            }
        }
        
        window.scrollBy(0, 800);
        await new Promise(r => setTimeout(r, 2000));
    }
    
    console.log(`✅ 任务完成！共评论 ${commented} 条`);
    alert(`任务完成！共评论 ${commented} 条`);
})();
"@

Write-Host "🔧 自动化脚本模板" -ForegroundColor Green
Write-Host $AutoScript -ForegroundColor Gray
