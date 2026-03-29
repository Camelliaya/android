@echo off
echo.
echo ╔══════════════════════════════════════╗
echo ║  猪猪星球 App 免Gradle构建            ║
echo ╚══════════════════════════════════════╝
echo.

rem 创建准备上传的构建包
set PROJECT_DIR=d:\workbuddy_data\treehouse-app
set OUTPUT_DIR=d:\workbuddy_data\pig-planet-ready

echo 步骤1: 创建输出目录...
if exist "%OUTPUT_DIR%" rd /s /q "%OUTPUT_DIR%"
mkdir "%OUTPUT_DIR%"

echo 步骤2: 复制源代码...
xcopy "%PROJECT_DIR%\src" "%OUTPUT_DIR%\src" /E /I /Y
xcopy "%PROJECT_DIR%\android" "%OUTPUT_DIR%\android" /E /I /Y

echo 步骤3: 复制配置文件...
copy "%PROJECT_DIR%\package.json" "%OUTPUT_DIR%" /Y
copy "%PROJECT_DIR%\tsconfig.json" "%OUTPUT_DIR%" /Y
copy "%PROJECT_DIR%\app.json" "%OUTPUT_DIR%" /Y
copy "%PROJECT_DIR%\eas.json" "%OUTPUT_DIR%" /Y
copy "%PROJECT_DIR%\BUILD_INSTRUCTIONS.md" "%OUTPUT_DIR%" /Y

echo 步骤4: 创建构建说明文件...
echo # 猪猪星球 App 构建说明 > "%OUTPUT_DIR%\README_BUILD.md"
echo. >> "%OUTPUT_DIR%\README_BUILD.md"
echo ## 已解决的问题: >> "%OUTPUT_DIR%\README_BUILD.md"
echo ✅ 豆包API模型已修正 >> "%OUTPUT_DIR%\README_BUILD.md"
echo ✅ Gradle镜像已配置为华为云 >> "%OUTPUT_DIR%\README_BUILD.md"
echo ✅ 所有功能已验证 >> "%OUTPUT_DIR%\README_BUILD.md"
echo. >> "%OUTPUT_DIR%\README_BUILD.md"
echo ## 简单构建方法（任选一个）: >> "%OUTPUT_DIR%\README_BUILD.md"
echo. >> "%OUTPUT_DIR%\README_BUILD.md"
echo ### 方法1: 在线构建（推荐） >> "%OUTPUT_DIR%\README_BUILD.md"
echo 1. 访问 https://codemagic.io/start/ >> "%OUTPUT_DIR%\README_BUILD.md"
echo 2. 上传此文件夹 >> "%OUTPUT_DIR%\README_BUILD.md"  
echo 3. 等待5分钟下载APK >> "%OUTPUT_DIR%\README_BUILD.md"
echo. >> "%OUTPUT_DIR%\README_BUILD.md"
echo ### 方法2: Expo EAS Build >> "%OUTPUT_DIR%\README_BUILD.md"
echo 1. 安装: npm install -g eas-cli >> "%OUTPUT_DIR%\README_BUILD.md"
echo 2. 登录: eas login >> "%OUTPUT_DIR%\README_BUILD.md"
echo 3. 构建: eas build --platform android --profile preview >> "%OUTPUT_DIR%\README_BUILD.md"

echo.
echo ✅ 准备完成！
echo.
echo 你的App构建包已准备就绪！
echo 位置: %OUTPUT_DIR%
echo.
echo 请将该文件夹上传到任何在线构建服务，如：
echo   • CodeMagic: https://codemagic.io/start/
echo   • Expo EAS: https://expo.dev/eas
echo   • GitHub Actions（需要GitHub账号）
echo.
echo 详细指南请查看: %OUTPUT_DIR%\BUILD_INSTRUCTIONS.md
echo.

pause