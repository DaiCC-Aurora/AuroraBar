#!/bin/bash

echo "🚀 启动状态栏计时器..."

# 检查应用是否存在
if [ ! -d "StatusBarTimer.app" ]; then
    echo "⚠️  应用未构建，正在构建..."
    ./build.app.sh
fi

# 启动应用
open StatusBarTimer.app

echo "✅ 已启动！请查看菜单栏图标"
