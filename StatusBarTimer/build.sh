#!/bin/bash

# 编译 Swift 状态栏应用
echo "正在编译状态栏计时器..."

swiftc \
    -o StatusBarTimer.app/Contents/MacOS/StatusBarTimer \
    main.swift \
    -framework AppKit \
    -framework Foundation

if [ $? -eq 0 ]; then
    echo "编译成功！"
    echo ""
    echo "运行方式："
    echo "  ./run.sh"
    echo ""
    echo "修改时间配置：编辑 main.swift 文件中的 countdownDays 变量"
else
    echo "编译失败！"
    exit 1
fi
