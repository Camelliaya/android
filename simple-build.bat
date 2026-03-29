@echo off
echo 🐷 猪猪星球 App APK 构建脚本
echo ========================================
echo.

cd /d "%~dp0android"

if not exist "gradlew.bat" (
    echo ❌ 错误：未找到 gradlew.bat
    pause
    exit /b 1
)

echo 🔨 开始构建 Release APK...
echo ⏱️  预计需要 2-5 分钟...
echo.

:: 清理之前的构建
gradlew.bat clean 2>nul

:: 构建 release APK
gradlew.bat assembleRelease

echo.
echo 📁 查找生成的 APK 文件...
dir /s /b *.apk

echo.
if exist "app\build\outputs\apk\release\app-release.apk" (
    echo 🎉 APK 构建成功！
    echo 📱 文件位置：%~dp0android\app\build\outputs\apk\release\app-release.apk
    echo 📏 文件大小：%~z0android\app\build\outputs\apk\release\app-release.apk bytes
) else (
    echo ❌ APK 构建失败！
    echo 📋 请检查 build.log 文件
)

echo.
echo 🐷 构建完成！
pause