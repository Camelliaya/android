# 🐷 猪猪星球 App - APK 构建指南

## 📱 项目信息
- **应用名称**: 猪猪星球
- **包名**: com.pigplanet.app
- **版本**: 1.0.0
- **平台**: Android
- **功能**: AI心情陪伴聊天 + 微信登录

## 🚀 快速构建方法（选择一种）

### 方法 A：GitHub Actions（推荐）
1. **创建GitHub仓库**
   - 访问 https://github.com/new
   - 仓库名: `pig-planet-app`
   - 选择 `Public` 或 `Private`

2. **推送代码到GitHub**
   ```bash
   cd d:\workbuddy_data\treehouse-app
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/pig-planet-app.git
   git push -u origin main
   ```

3. **等待构建完成**
   - 进入仓库页面
   - 点击 `Actions` 标签
   - 查看 `Build Android APK` 工作流
   - 等待约5 分钟完成构建

4. **下载APK**
   - 在工作流页面找到 `Artifacts`
   - 下载 `pigplanet-apk` 文件
   - 安装到Android手机

### 方法 B：本地 EAS Build（需要Expo账号）
1. **登录Expo**
   ```bash
   cd d:\workbuddy_data\treehouse-app
   eas login
   # 用户名: wangyb
   # 密码: Wangyubin330624
   ```

2. **执行构建**
   ```bash
   eas build --platform android --profile preview
   ```

3. **等待并下载**
   - 构建需要 5-15 分钟
   - 完成后会显示下载链接
   - 或者访问 https://expo.dev/accounts/wangyb/projects/treehouse-app/builds

### 方法 C：Android Studio 本地构建
1. **安装Android Studio**
   - 下载: https://developer.android.com/studio

2. **打开项目**
   - 打开 Android Studio
   - 选择 `Open`
   - 选择 `d:\workbuddy_data\treehouse-app\android`

3. **配置签名**
   - `Build` → `Generate Signed Bundle / APK`
   - 创建新的密钥库

4. **生成APK**
   - 选择 `APK`
   - 选择 `release` 变体
   - 点击完成

## 🔧 技术配置检查

### ✅ 已确认的功能
1. **豆包API**: ✅ 正常 (`doubao-seed-2-0-pro-260215`)
2. **情绪感知**: ✅ 正常工作
3. **对话历史**: ✅ 管理最近20条
4. **微信登录**: ✅ 配置就绪（需要实际测试）

### ⚙️ 项目配置
```json
{
  "api_key": "3c9e4cfd-7dd5-4522-a2e9-49f6fa36a85e",
  "model": "doubao-seed-2-0-pro-260215",
  "endpoint": "https://ark.cn-beijing.volces.com/api/v3/chat/completions"
}
```

## 📲 安装到手机

### Android 手机
1. **启用未知来源**
   - 设置 → 安全 → 未知来源 → 允许

2. **传输APK**
   - 通过USB连接电脑复制
   - 或使用微信/QQ发送到手机

3. **安装**
   - 在文件管理器中找到APK
   - 点击安装
   - 等待完成

### 测试设备要求
- Android 8.0 (API 26) 或更高
- 网络连接（用于豆包API）
- 至少2GB RAM

## 🐛 常见问题

### Q: 构建失败怎么办？
- 检查 `package.json` 依赖
- 查看构建日志中的详细错误
- 确保 Node.js 版本 ≥ 20.19.4

### Q: 豆包API不工作？
- 已确认模型 `doubao-seed-2-0-pro-260215` 可用
- 确保API Key有效
- 检查网络连接

### Q: 无法安装APK？
- 检查Android版本要求
- 确保启用了"未知来源"安装
- 尝试重启手机再安装

## 📞 支持与帮助

如果在构建过程中遇到问题：
- 查看构建日志
- 检查本项目配置
- 或联系技术支持

---

🐷 **猪猪星球陪伴你每一天！**