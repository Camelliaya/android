@echo off
echo ========================================
echo  🐷 猪猪星球 App APK 构建脚本 (Windows)
echo ========================================
echo.

REM 步骤1：检查项目
if not exist "package.json" (
    echo ❌ 错误：未找到 package.json
    pause
    exit /b 1
)
echo ✅ 找到 package.json

REM 步骤2：安装依赖
echo 🔧 安装项目依赖...
call npm install

REM 步骤3：检查 EAS CLI
echo 📦 检查 EAS CLI...
where eas >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ⚠️ EAS CLI 未安装，正在安装...
    call npm install -g eas-cli
) else (
    echo ✅ EAS CLI 已安装
)

echo.
echo ========================================
echo 🔐 重要：需要手动登录 Expo
echo ========================================
echo.
echo 请按以下步骤操作：
echo 1. 打开新的命令提示符窗口
echo 2. 进入项目目录：cd /d "d:\workbuddy_data\treehouse-app"
echo 3. 运行登录命令：eas login
echo 4. 输入用户名：wangyb
echo 5. 输入密码：Wangyubin330624
echo.
set /p LOGGED_IN=⚠️  是否已完成登录？(y/n): 

if /i not "%LOGGED_IN%"=="y" (
    echo ❌ 请先登录再继续构建
    pause
    exit /b 1
)

REM 步骤5：开始构建
echo.
echo ========================================
echo 🚀 开始 APK 构建...
echo ========================================
echo 📱 平台：Android
echo 📦 格式：APK
echo ⏱️  预计时间：5-15分钟
echo.

REM 使用本地构建（需要Android SDK环境）
echo 🔨 正在执行构建...
eas build --platform android --profile preview

echo.
echo ========================================
echo 🎉 构建完成！
echo ========================================
echo.
echo 📁 APK 文件位置：
echo   1. 构建完成后的下载链接会在控制台显示
echo   2. 或者访问：https://expo.dev/accounts/wangyb/projects/treehouse-app/builds
echo.
echo 📱 安装到手机：
echo   1. 下载 APK 文件到电脑
echo   2. 通过 USB 或微信传送到手机
echo   3. 在手机设置中开启"安装未知来源应用"
echo   4. 找到 APK 文件并点击安装
echo   5. 运行"猪猪星球"应用
echo.
echo 🐷 猪猪星球陪伴你每一天！
pause