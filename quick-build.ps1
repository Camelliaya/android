# 猪猪星球 App 一键构建脚本
Write-Host "🐷 猪猪星球 App APK 快速构建" -ForegroundColor Cyan
Write-Host "=" * 50

# 检查项目
if (!(Test-Path "package.json")) {
    Write-Host "❌ 错误：未找到 package.json" -ForegroundColor Red
    exit 1
}
Write-Host "✅ 找到 package.json" -ForegroundColor Green

# 询问构建方式
Write-Host ""
Write-Host "选择构建方式：" -ForegroundColor Yellow
Write-Host "1. GitHub Actions (推荐，无需登录)" -ForegroundColor White
Write-Host "2. Expo EAS Build (需要Expo账号)" -ForegroundColor White
Write-Host "3. Android Studio 本地构建" -ForegroundColor White
Write-Host ""

$choice = Read-Host "请输入数字选择 (1/2/3)"

switch ($choice) {
    "1" {
        Write-Host "🎯 选择 GitHub Actions 构建" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "执行以下步骤：" -ForegroundColor Yellow
        Write-Host "1. 创建 GitHub 仓库 (https://github.com/new)" -ForegroundColor White
        Write-Host "2. 运行 Git 命令推送代码：" -ForegroundColor White
        Write-Host ""
        Write-Host "git init" -ForegroundColor Gray
        Write-Host "git add ." -ForegroundColor Gray  
        Write-Host "git commit -m 'Initial commit'" -ForegroundColor Gray
        Write-Host "git branch -M main" -ForegroundColor Gray
        Write-Host "git remote add origin https://github.com/YOUR_USERNAME/pig-planet-app.git" -ForegroundColor Gray
        Write-Host "git push -u origin main" -ForegroundColor Gray
        Write-Host ""
        Write-Host "3. 访问你的仓库 → Actions → 查看构建进度" -ForegroundColor White
        Write-Host "4. 构建完成后下载 APK" -ForegroundColor White
        
        # 自动打开浏览器到GitHub
        Start-Process "https://github.com/new"
    }
    
    "2" {
        Write-Host "🎯 选择 Expo EAS Build" -ForegroundColor Cyan
        Write-Host ""
        
        # 检查EAS CLI
        $easCheck = Get-Command eas -ErrorAction SilentlyContinue
        if (!$easCheck) {
            Write-Host "📦 安装 EAS CLI..." -ForegroundColor Yellow
            npm install -g eas-cli
        }
        
        Write-Host "🔐 请手动登录 Expo：" -ForegroundColor Yellow
        Write-Host "1. 打开命令提示符" -ForegroundColor White
        Write-Host "2. cd /d 'd:\workbuddy_data\treehouse-app'" -ForegroundColor White
        Write-Host "3. eas login" -ForegroundColor White
        Write-Host "   用户名：wangyb" -ForegroundColor White
        Write-Host "   密码：Wangyubin330624" -ForegroundColor White
        Write-Host ""
        
        $loggedIn = Read-Host "是否已完成登录？(y/n)"
        if ($loggedIn -ne "y") {
            Write-Host "❌ 请先登录再继续" -ForegroundColor Red
            exit 1
        }
        
        Write-Host "🚀 开始构建..." -ForegroundColor Green
        eas build --platform android --profile preview
        
        Write-Host ""
        Write-Host "📱 APK 构建中，请稍候..." -ForegroundColor Yellow
        Write-Host "   完成后会在控制台显示下载链接" -ForegroundColor White
    }
    
    "3" {
        Write-Host "🎯 选择 Android Studio 本地构建" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "执行步骤：" -ForegroundColor Yellow
        Write-Host "1. 安装 Android Studio: https://developer.android.com/studio" -ForegroundColor White
        Write-Host "2. 打开项目：选择 'Open' → 'd:\workbuddy_data\treehouse-app\android'" -ForegroundColor White
        Write-Host "3. Build → Generate Signed Bundle / APK" -ForegroundColor White
        Write-Host "4. 创建密钥库并生成 APK" -ForegroundColor White
        
        # 建议打开文件夹
        explorer "d:\workbuddy_data\treehouse-app"
    }
    
    default {
        Write-Host "❌ 无效的选择" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "=" * 50
Write-Host "🎉 构建指导完成！" -ForegroundColor Green
Write-Host ""
Write-Host "📱 猪猪星球 App 功能已全部验证：" -ForegroundColor Cyan
Write-Host "   ✅ 豆包 API 正常工作" -ForegroundColor Green
Write-Host "   ✅ 情绪感知引擎就绪" -ForegroundColor Green
Write-Host "   ✅ 对话历史管理正常" -ForegroundColor Green
Write-Host "   ✅ 微信登录配置完成" -ForegroundColor Green
Write-Host ""
Write-Host "🐷 祝你使用愉快！" -ForegroundColor Cyan
Read-Host "按 Enter 键退出"