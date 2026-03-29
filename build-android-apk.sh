#!/bin/bash
# 猪猪星球 App APK 构建脚本
# 使用方法：在项目根目录运行 ./build-android-apk.sh

echo "🐷 猪猪星球 App APK 构建流程"
echo "================================"

# 步骤1：检查依赖
echo "🔍 步骤1：检查项目依赖..."
if [ ! -f "package.json" ]; then
    echo "❌ 错误：未找到 package.json"
    exit 1
fi

echo "✅ 找到 package.json"

# 步骤2：安装依赖
echo "🔧 步骤2：安装项目依赖..."
npm install

# 步骤3：检查 EAS CLI
echo "📦 步骤3：检查 EAS CLI..."
if ! command -v eas &> /dev/null; then
    echo "⚠️ EAS CLI 未安装，正在安装..."
    npm install -g eas-cli
else
    echo "✅ EAS CLI 已安装"
fi

# 步骤4：登录 Expo（需要手动）
echo "🔐 步骤4：Expo 账户登录"
echo "📝 请手动执行：eas login"
echo "   - 用户名：wangyb"
echo "   - 密码：Wangyubin330624"
echo ""
read -n1 -p "⚠️ 是否已完成登录？(y/n): " LOGGED_IN
echo ""

if [ "$LOGGED_IN" != "y" ] && [ "$LOGGED_IN" != "Y" ]; then
    echo "❌ 请先登录再继续构建"
    exit 1
fi

# 步骤5：开始构建
echo "🚀 步骤5：开始 APK 构建..."
echo "   📱 平台：Android"
echo "   📦 格式：APK"
echo "   ⏱️  预计时间：5-15分钟"
echo ""

# 构建命令
eas build --platform android --profile preview --local

echo ""
echo "🎉 构建完成！"
echo "📁 APK 文件位置："
echo "   - 本地构建：./builds/android-apk/app-release.apk"
echo "   - 云端构建：Expo 控制台下载"
echo ""
echo "📱 安装到手机："
echo "   1. 将 APK 文件复制到手机"
echo "   2. 在 Android 手机设置中开启\"未知来源\"安装"
echo "   3. 找到 APK 文件并点击安装"
echo "   4. 运行\"猪猪星球\"应用"

echo ""
echo "🐷 猪猪星球陪伴你每一天！"