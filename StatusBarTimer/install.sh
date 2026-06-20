#!/bin/bash

echo "🔧 正在安装状态栏计时器..."
echo ""

# 1. 构建应用
echo "步骤 1: 构建应用程序"
./build.app.sh

if [ $? -ne 0 ]; then
    echo "❌ 构建失败！"
    exit 1
fi

# 2. 复制到 Applications 目录
echo ""
echo "步骤 2: 安装到应用程序目录"
sudo cp -r StatusBarTimer.app /Applications/

echo "✅ 已安装到 /Applications/StatusBarTimer.app"

# 3. 设置开机自启动
echo ""
echo "步骤 3: 设置开机自启动"

# 创建 LaunchAgent 配置文件
mkdir -p ~/Library/LaunchAgents

cat > ~/Library/LaunchAgents/com.aurorabar.statusbartimer.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.aurorabar.statusbartimer</string>
    <key>ProgramArguments</key>
    <array>
        <string>/Applications/StatusBarTimer.app/Contents/MacOS/StatusBarTimer</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>~/Library/Logs/StatusBarTimer.log</string>
    <key>StandardErrorPath</key>
    <string>~/Library/Logs/StatusBarTimer.err.log</string>
</dict>
</plist>
EOF

# 加载 LaunchAgent
launchctl load ~/Library/LaunchAgents/com.aurorabar.statusbartimer.plist

if [ $? -eq 0 ]; then
    echo "✅ 已设置开机自启动"
else
    echo "⚠️  自启动设置可能失败，请手动运行：launchctl load ~/Library/LaunchAgents/com.aurorabar.statusbartimer.plist"
fi

echo ""
echo "=========================================="
echo "✅ 安装完成！"
echo "=========================================="
echo ""
echo "使用方式："
echo "  - 程序会自动在后台运行"
echo "  - 点击菜单栏图标查看菜单"
echo "  - 右键 → 退出 来关闭程序"
echo ""
echo "卸载方式："
echo "  ./uninstall.sh"
echo ""
