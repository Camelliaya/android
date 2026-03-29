Write-Host "╔══════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Gradle 镜像下载助手                  ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Host "正在解决 Gradle 下载网络问题..." -ForegroundColor Yellow
Write-Host ""

# 检查是否有可用的Gradle
$gradlePath = "$env:USERPROFILE\.gradle\wrapper\dists\gradle-9.0.0-bin"
Write-Host "检查本地Gradle缓存..." -ForegroundColor Gray

if (Test-Path $gradlePath) {
    Write-Host "✅ 已发现本地Gradle缓存" -ForegroundColor Green
    Write-Host "  位置: $gradlePath" -ForegroundColor Gray
} else {
    Write-Host "❌ 没有本地Gradle缓存，需要下载" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "请选择解决方案：" -ForegroundColor White
Write-Host ""
Write-Host "1. 使用手动下载方式（推荐）" -ForegroundColor Green
Write-Host "   - 用浏览器下载Gradle文件" -ForegroundColor Gray
Write-Host "   - 手动放入缓存目录" -ForegroundColor Gray
Write-Host ""
Write-Host "2. 使用替代构建方法" -ForegroundColor Green
Write-Host "   - 无需下载Gradle" -ForegroundColor Gray
Write-Host "   - 直接生成构建包上传" -ForegroundColor Gray
Write-Host ""
Write-Host "3. 查看Gradle下载链接" -ForegroundColor Green
Write-Host ""
Write-Host "4. 退出" -ForegroundColor Gray
Write-Host ""

$choice = Read-Host "请输入选项 (1-4)"

switch ($choice) {
    "1" {
        Write-Host ""
        Write-Host "📥 手动下载步骤：" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "1. 打开浏览器访问：" -ForegroundColor White
        Write-Host "   https://mirrors.huaweicloud.com/gradle/gradle-9.0.0-bin.zip" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "2. 下载后解压缩到：" -ForegroundColor White
        Write-Host "   $env:USERPROFILE\.gradle\wrapper\dists\gradle-9.0.0-bin\" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "3. 在此文件夹中创建随机名称的子文件夹" -ForegroundColor White
        Write-Host "   例如: bv7q6u6jfqcxm8b5h8vhrqkiv\" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "4. 将解压内容放入，然后重新运行构建" -ForegroundColor White
        Pause
    }
    "2" {
        Write-Host ""
        Write-Host "🚀 替代构建方案：" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "1. 访问在线构建服务：" -ForegroundColor White
        Write-Host "   • CodeMagic: https://codemagic.io/start/" -ForegroundColor Yellow
        Write-Host "   • Expo Build: https://expo.dev/eas" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "2. 直接上传项目文件夹：" -ForegroundColor White
        Write-Host "   d:\workbuddy_data\treehouse-app" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "3. 等待5-10分钟获取APK" -ForegroundColor White
        Write-Host ""
        Write-Host "✅ 这是最快速稳定的方法！" -ForegroundColor Green
        Pause
    }
    "3" {
        Write-Host ""
        Write-Host "🌐 可用的Gradle镜像：" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "📦 华为云（推荐）:" -ForegroundColor Green
        Write-Host "   https://mirrors.huaweicloud.com/gradle/gradle-9.0.0-bin.zip" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "📦 腾讯云:" -ForegroundColor Green
        Write-Host "   https://mirrors.cloud.tencent.com/gradle/gradle-9.0.0-bin.zip" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "📦 清华镜像:" -ForegroundColor Green
        Write-Host "   https://mirrors.tuna.tsinghua.edu.cn/gradle/gradle-9.0.0-bin.zip" -ForegroundColor Yellow
        Write-Host ""
        Pause
    }
}