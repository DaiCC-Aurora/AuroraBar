#!/bin/bash

echo "🗑️  正在卸载状态栏计时器..."
echo ""

# 1. 停止并移除 LaunchAgent
echo "步骤 1: 停止自启动服务"
launchctl unload ~/Library/LaunchAgents/com.aurorabar.statusbartimer.plist 2>/dev/null
rm -f ~/Library/LaunchAgents/com.aurorabar.statusbartimer.plist
echo "✅ 已移除自启动配置"

# 2. 移除应用程序
echo ""
echo "步骤 2: 移除应用程序"
sudo rm -rf /Applications/StatusBarTimer.app
echo "✅ 已移除应用程序"

echo ""
echo "=========================================="
echo "✅ 卸载完成！"
echo "=========================================="
echo ""
