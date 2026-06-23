<div align="center">
  <h1>Nrfr - Android 16 优化版</h1>
  <p>🌍 免 Root 的 SIM 卡国家码修改工具 | Android 16 兼容优化版</p>

  <p>
    <img src="https://img.shields.io/badge/platform-Android-3DDC84?logo=android" alt="Platform">
    <img src="https://img.shields.io/badge/Android-8+-3DDC84?logo=android" alt="Android Version">
    <img src="https://img.shields.io/badge/Android_16-Compatible-3DDC84?logo=android" alt="Android 16">
    <img src="https://img.shields.io/badge/License-Apache_2.0-blue" alt="License">
    <img src="https://img.shields.io/github/v/release/Swimteam0/nrfr-android16-optimized?style=flat" alt="Release">
  </p>
</div>

## 📋 项目说明

本项目是 [Ackites/Nrfr](https://github.com/Ackites/Nrfr) 的 **Android 16 兼容优化版本**。

## 📥 下载

**最新版本**: [v1.0.4](https://github.com/Swimteam0/nrfr-android16-optimized/releases/tag/v1.0.4)

[![Download APK](https://img.shields.io/github/downloads/Swimteam0/nrfr-android16-optimized/v1.0.4/app-debug.apk?style=for-the-badge&label=Download%20APK)](https://github.com/Swimteam0/nrfr-android16-optimized/releases/download/v1.0.4/app-debug.apk)

### 🔧 Android 16 优化内容

在 Android 16 (API 35) 中，Google 对系统 API 进行了安全限制，导致原版 Nrfr 无法正常工作。本版本进行了以下优化：

1. **反射调用隐藏 API**：使用反射替代直接调用，避免编译时 API 检查问题
2. **Instrumentation 机制**：通过 Android Instrumentation 机制绕过 shell 用户限制
3. **权限委派**：使用 `startDelegateShellPermissionIdentity` 获取必要权限
4. **向下兼容**：保持对 Android 8-15 的完全兼容

### 🐛 修复的问题

- 修复 `CarrierConfigManager.overrideConfig()` 在 Android 16 上抛出 `SecurityException: cannot be invoked by shell` 的问题
- 修复 `TelephonyFrameworkInitializer` 等隐藏 API 的访问限制
- 修复 `SubscriptionManager.getSubId()` 的反射调用

## ✨ 特性

- 🔒 **安全可靠**
  - 无需 Root 权限
  - 不修改系统文件
  - 不影响系统稳定性
  - 不会对 SIM 卡造成任何影响

- 🔄 **功能完善**
  - 支持随时还原修改
  - 支持双卡设备，可分别配置
  - 一次修改永久生效，重启后保持

- 🚀 **简单易用**
  - 一键启动工具
  - 智能检测设备和 SIM 卡状态
  - 自动安装所需应用
  - 简洁优雅的用户界面

## 📱 使用案例

- 🌏 解锁运营商限制，使用更多本地功能
- 🔓 突破某些区域限制的应用和服务
- 🛠️ 解决国际漫游时的兼容性问题
- 🌐 帮助使用海外 SIM 卡获得更好的本地化体验
- ⚙️ 解决部分应用识别 SIM 卡地区错误的问题

## 🚀 快速开始

1. **准备手机**
   - 启用开发者选项
   - 开启 USB 调试
   - 开启 USB 调试（安全设置）

2. **连接手机到电脑**
   - 使用数据线将手机连接到电脑
   - 在手机上允许 USB 调试授权

3. **下载并启动 Nrfr**
   - 从 Release 页面下载最新版本
   - 解压并运行 Nrfr 快速启动工具
   - 工具会自动检测已连接的设备

4. **安装必要组件**
   - 工具会自动安装 Shizuku 到手机
   - 按照提示启用 Shizuku
   - 等待工具自动安装 Nrfr 应用

5. **修改国家码**
   - 在手机上打开 Nrfr 应用
   - 选择需要修改的 SIM 卡
   - 设置目标国家码
   - 应用修改

## 📦 构建

```bash
# 进入 Android 应用目录
cd app

# 使用 Gradle 构建 Debug 版本
./gradlew assembleDebug

# 构建 Release 版本
./gradlew assembleRelease
```

构建完成后，可以在 `app/build/outputs/apk/` 找到生成的 APK 文件。

## 📝 依赖项

- [Shizuku](https://shizuku.rikka.app/) - 用于提供特权服务
- [HiddenApiBypass](https://github.com/LSPosed/HiddenApiBypass) - 用于绕过隐藏 API 限制

## 🙏 致谢与出处

**原项目**: [Ackites/Nrfr](https://github.com/Ackites/Nrfr)
- 感谢原作者 [@Ackites](https://github.com/Ackites) 的优秀工作
- 原项目采用 [Apache-2.0](LICENSE) 许可证

**Android 16 修复参考**: [mmkkllpp/Nrfr-Android16-Fix](https://github.com/mmkkllpp/Nrfr-Android16-Fix)
- 感谢 [@mmkkllpp](https://github.com/mmkkllpp) 提供的 Android 16 兼容方案

## 📄 许可证

本项目基于原项目采用 [Apache-2.0](LICENSE) 许可证。

## ⚠️ 免责声明

本工具仅供学习和研究使用。使用本工具修改系统设置可能会影响设备的正常使用，请自行承担风险。作者不对任何可能的损失负责。
