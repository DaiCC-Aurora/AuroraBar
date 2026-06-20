#!/bin/bash

APP_NAME="StatusBarTimer"
INSTALL_DIR="/Applications"
INSTALLED_APP="$INSTALL_DIR/$APP_BUNDLE"
LAUNCH_AGENT_DIR="$HOME/Library/LaunchAgents"
LAUNCH_AGENT_PLIST="$LAUNCH_AGENT_DIR/com.aurorabar.statusbartimer.plist"

echo "================================"
echo "  $APP_NAME 卸载程序"
echo "================================"
echo ""

# 1. 停止应用
echo "🛑 正在停止应用..."
osascript -e 'tell application "StatusBarTimer" to quit' 2>/dev/null || true
pkill -f "StatusBarTimer.app" 2>/dev/null || true

# 2. 移除自启动配置
echo ""
echo "🗑️ 移除自启动配置..."
if [ -f "$LAUNCH_AGENT_PLIST" ]; then
    launchctl unload "$LAUNCH_AGENT_PLIST" 2>/dev/null || true
    rm -f "$LAUNCH_AGENT_PLIST"
    echo "✅ 自启动已禁用"
else
    echo "ℹ️  未发现自启动配置"
fi

# 3. 删除应用
echo ""
echo "🗑️  删除应用程序..."
if [ -d "$INSTALLED_APP" ]; then
    sudo rm -rf "$INSTALLED_APP"
    echo "✅ 应用已删除"
else
    echo "ℹ️  应用未安装"
fi

# 4. 清理日志
echo ""
echo "🧹 清理日志文件..."
rm -f /tmp/statusbartimer.log /tmp/statusbartimer.err
echo "✅ 日志已清理"

echo ""
echo "================================"
echo "  卸载完成！"
echo "================================"
