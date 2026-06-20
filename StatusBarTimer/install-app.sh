#!/bin/bash

APP_NAME="StatusBarTimer"
APP_BUNDLE="$APP_NAME.app"
INSTALL_DIR="$HOME/Applications"
INSTALLED_APP="$INSTALL_DIR/$APP_BUNDLE"
LAUNCH_AGENT_DIR="$HOME/Library/LaunchAgents"
LAUNCH_AGENT_PLIST="$LAUNCH_AGENT_DIR/com.aurorabar.statusbartimer.plist"

echo "================================"
echo "  $APP_NAME 安装程序"
echo "================================"
echo ""

# 创建用户 Applications 目录
mkdir -p "$INSTALL_DIR"

# 1. 构建应用
echo "📦 正在构建应用程序..."
./build.app.sh

if [ ! -d "$APP_BUNDLE" ]; then
    echo "❌ 构建失败！"
    exit 1
fi

echo ""

# 2. 停止已运行的实例
echo "🛑 停止已运行的实例..."
osascript -e 'tell application "StatusBarTimer" to quit' 2>/dev/null || true
pkill -f "StatusBarTimer.app" 2>/dev/null || true
sleep 1

# 3. 安装应用到 ~/Applications
echo ""
echo "📥 正在安装到 ~/Applications..."
rm -rf "$INSTALLED_APP"
cp -r "$APP_BUNDLE" "$INSTALL_DIR/"

if [ ! -d "$INSTALLED_APP" ]; then
    echo "❌ 安装失败！"
    exit 1
fi

echo "✅ 应用已安装到：$INSTALLED_APP"

# 4. 创建 LaunchAgent 实现自启动
echo ""
echo "⚙️ 配置开机自启动..."

mkdir -p "$LAUNCH_AGENT_DIR"

cat > "$LAUNCH_AGENT_PLIST" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.aurorabar.statusbartimer</string>
    <key>ProgramArguments</key>
    <array>
        <string>$HOME/Applications/StatusBarTimer.app/Contents/MacOS/StatusBarTimer</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/tmp/statusbartimer.log</string>
    <key>StandardErrorPath</key>
    <string>/tmp/statusbartimer.err</string>
</dict>
</plist>
EOF

# 加载 LaunchAgent
launchctl unload "$LAUNCH_AGENT_PLIST" 2>/dev/null || true
launchctl load "$LAUNCH_AGENT_PLIST"

echo "✅ 自启动已配置"

# 5. 启动应用
echo ""
echo "🚀 正在启动应用..."
open "$INSTALLED_APP"

sleep 2

# 检查是否运行
if pgrep -f "StatusBarTimer.app" > /dev/null; then
    echo "✅ 应用运行中"
else
    echo "⚠️ 应用未启动，请手动运行：open $INSTALLED_APP"
fi

echo ""
echo "================================"
echo "  安装完成！"
echo "================================"
echo ""
echo "应用位置：$INSTALLED_APP"
echo "自启动：已启用"
echo "日志文件：/tmp/statusbartimer.log"
echo ""
echo "卸载命令："
echo "  ./uninstall-app.sh"
echo ""
