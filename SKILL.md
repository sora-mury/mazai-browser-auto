# Mazai Browser Auto Skill

优化版的浏览器自动化 Skill，为 OpenClaw 提供稳定可靠的浏览器控制能力。

## 核心功能

1. **Profile 管理**：创建/管理持久化浏览器 Profile，继承登录状态
2. **Auto-Attach**：自动关联已打开的浏览器 Tab，解决切换 Tab 断联问题
3. **Allowlist 自动配置**：常用网站自动接管（小红书、知乎、百度等）
4. **预置工作流**：小红书养号、点赞、评论等常用自动化脚本

## 目录结构

```
mazai-browser-auto/
├── SKILL.md                    # 本文件
├── scripts/
│   ├── setup-profile.ps1        # 创建持久化 Profile（Windows）
│   ├── setup-profile.sh         # 创建持久化 Profile（macOS/Linux）
│   ├── check-status.ps1         # 检查浏览器连接状态
│   └── quick-start.ps1          # 快速开始指南
└── workflows/
│   ├── xiaohongshu-like.ps1     # 小红书点赞工作流
│   ├── xiaohongshu-comment.ps1  # 小红书评论工作流
│   └── bilibili-watch.ps1       # B站观看工作流
```

## 快速开始

### 1. 创建 Profile（Windows PowerShell）

```powershell
# 以管理员身份运行
.\scripts\setup-profile.ps1
```

该脚本会自动：
- 创建 Profile 目录：`~/.openclaw/browser/profiles/OpenClaw-Auto`
- 生成 Chrome 启动脚本

### 2. 启动 Chrome 并登录

1. 双击运行 Profile 目录中的 `Launch-OpenClaw-Chrome.bat`
2. 用这个 Chrome 窗口登录小红书、知乎等网站
3. 登录完成后关闭窗口（不要完全退出 Chrome）

### 3. 使用 OpenClaw 控制浏览器

在飞书中使用 browser 工具：
- `profile: "chrome"` - 控制你当前打开的 Chrome
- 发送导航指令如"打开小红书"

## 预置工作流

工作流脚本提供自动化操作模板，在浏览器控制台执行：

### 小红书点赞

```powershell
# 运行脚本获取自动化代码
.\workflows\xiaohongshu-like.ps1 -LikeCount 5
```

功能：自动滚动浏览并点赞指定数量笔记

### 小红书评论

```powershell
# 运行脚本
.\workflows\xiaohongshu-comment.ps1 -Content "写的真好"
```

功能：自动找到笔记并发表评论

### B站观看

```powershell
.\workflows\bilibili-watch.ps1 -WatchCount 10 -WatchDuration 15
```

功能：自动观看推荐视频，模拟养号行为

## 故障排除

### 无法连接浏览器

1. 检查 Chrome 是否已启动
2. 检查 Browser Relay 插件是否安装
3. 点击插件图标确保显示"已连接"

### Profile 不生效

确认使用的是带 `--profile-directory` 参数的 Chrome 快捷方式

## 依赖

- OpenClaw Gateway 已启动
- Chrome 浏览器已安装
- Browser Relay 插件已加载（可选，用于 Tab 接管）
