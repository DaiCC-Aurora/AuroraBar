#!/bin/bash

# 创建 App Bundle 结构
echo "正在构建应用程序包..."

mkdir -p StatusBarTimer.app/Contents/MacOS
mkdir -p StatusBarTimer.app/Contents/Resources

# 编译 Swift 代码
swiftc \
    -o StatusBarTimer.app/Contents/MacOS/StatusBarTimer \
    main.swift \
    -framework AppKit \
    -framework Foundation

if [ $? -ne 0 ]; then
    echo "编译失败！"
    exit 1
fi

# 创建 Info.plist
cat > StatusBarTimer.app/Contents/Info.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>StatusBarTimer</string>
    <key>CFBundleIdentifier</key>
    <string>com.aurorabar.statusbartimer</string>
    <key>CFBundleName</key>
    <string>Status Bar Timer</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
EOF

chmod +x StatusBarTimer.app/Contents/MacOS/StatusBarTimer

echo "✅ 构建完成！"
echo ""
echo "运行方式："
echo "  open StatusBarTimer.app"
echo ""
echo "退出方式："
echo "  右键点击菜单栏图标 → 退出"
echo ""
echo "修改时间配置：编辑 main.swift 文件中的 countdownDays 变量"
