@echo off
echo.
echo ╔══════════════════════════════════════╗
echo ║  Gradle 缓存修复工具                  ║
echo ╚══════════════════════════════════════╝
echo.

echo 步骤1: 停止所有Gradle进程...
cd /d "%~dp0android"
gradlew.bat --stop > nul 2>&1

echo 步骤2: 清理Gradle缓存...
set GRADLE_CACHE=%USERPROFILE%\.gradle

echo 清理 wrapper/dists/gradle-9.0.0-bin...
if exist "%GRADLE_CACHE%\wrapper\dists\gradle-9.0.0-bin" (
    rmdir /s /q "%GRADLE_CACHE%\wrapper\dists\gradle-9.0.0-bin"
    echo ✅ 清理Gradle 9.0.0-bin
) else (
    echo ℹ️ 未找到gradle-9.0.0-bin文件夹
)

echo 清理caches目录...
if exist "%GRADLE_CACHE%\caches" (
    rmdir /s /q "%GRADLE_CACHE%\caches"
    echo ✅ 清理Gradle caches
) else (
    echo ℹ️ 未找到caches文件夹
)

echo 步骤3: 清理项目构建缓存...
if exist "android\.gradle" (
    rmdir /s /q "android\.gradle"
    echo ✅ 清理项目.gradle文件夹
)

if exist "android\build" (
    rmdir /s /q "android\build"
    echo ✅ 清理build文件夹
)

if exist "android\app\build" (
    rmdir /s /q "android\app\build"
    echo ✅ 清理app/build文件夹
)

echo.
echo 步骤4: 准备重新构建...
echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║  修复完成！请重新构建                                   ║
echo ║                                                         ║
echo ║  建议构建方案：                                         ║
echo ║                                                         ║
echo ║  A. 手动下载Gradle（如果网络慢）                       ║
echo ║     1. 下载: https://mirrors.huaweicloud.com/gradle/gradle-9.0.0-bin.zip ║
echo ║     2. 解压到: %USERPROFILE%\.gradle\wrapper\dists\gradle-9.0.0-bin\[随机文件夹]\ ║
echo ║                                                         ║
echo ║  B. 使用在线构建服务（最简单）                         ║
echo ║     1. 上传项目到 https://codemagic.io/start/          ║
echo ║     2. 等待5分钟下载APK                               ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo 清理完成！现在可以重新尝试构建。
echo.
pause