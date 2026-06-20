# StatusBarTimer - macOS 状态栏计时器

一个轻量化的 macOS 状态栏计时器应用，支持倒计时和正计时循环显示。

## 功能特点

- ⏳ **倒计时**：显示距离目标日期的剩余天数
- ⏱️ **正计时**：显示从指定起始日期开始的天数
- 🔄 **30 秒循环滚动**：自动在两个计时器之间切换显示
- 🖱️ **右键菜单**：查看状态、重置计时器、退出程序
- 💤 **后台运行**：几乎不占用系统资源
- 🚀 **开机自启**：可设置为开机自动启动

## 快速开始

### 安装并开机自启

```bash
./install.sh
```

需要输入管理员密码将应用复制到 `/Applications` 目录。

### 手动运行

```bash
./start.sh
```

或直接打开 `StatusBarTimer.app`

### 卸载

```bash
./uninstall.sh
```

会移除应用程序并禁用开机自启。

## 配置修改

编辑 [`main.swift`](main.swift) 文件第 6-12 行：

```swift
// ==================== 配置区域 ====================
// 倒计时目标日期（年，月，日，时，分，秒）
let countdownTargetDate = DateComponents(calendar: Calendar.current, year: 2026, month: 7, day: 1, hour: 0, minute: 0, second: 0).date!

// 正计时起始日期（设置为你想要开始计数的日期）
let stopwatchStartDate = Calendar.current.date(byAdding: .day, value: -30, to: Date())!

// 滚动间隔（秒）
let scrollInterval: TimeInterval = 30.0
// ================================================
```

### 配置说明

| 配置项 | 说明 | 示例 |
|--------|------|------|
| `countdownTargetDate` | 倒计时的目标日期 | `year: 2026, month: 7, day: 1` → 2026 年 7 月 1 日 |
| `stopwatchStartDate` | 正计时的起始日期 | `-30` 天表示从 30 天前开始 |
| `scrollInterval` | 滚动切换间隔（秒） | `30.0` → 每 30 秒切换一次 |

### 常用配置示例

**示例 1：倒计时到高考（2025 年 6 月 7 日）**
```swift
let countdownTargetDate = DateComponents(calendar: Calendar.current, year: 2025, month: 6, day: 7).date!
```

**示例 2：正计时从项目启动日开始（比如 90 天前）**
```swift
let stopwatchStartDate = Calendar.current.date(byAdding: .day, value: -90, to: Date())!
```

**示例 3：改为 60 秒滚动**
```swift
let scrollInterval: TimeInterval = 60.0
```

## 使用方式

1. 启动后，菜单栏会显示当前计时器（只显示天数）
2. 每 30 秒自动切换显示下一个计时器
3. 点击图标可查看：
   - 所有计时器的当前状态
   - 当前时间和目标日期
   - 重置当前或全部计时器
   - 隐藏/显示窗口
   - 退出程序

## 项目结构

```
StatusBarTimer/
├── main.swift           # 源代码
├── build.app.sh         # 构建脚本
├── install.sh          # 安装脚本（含自启动配置）
├── uninstall.sh        # 卸载脚本
├── start.sh            # 快速启动脚本
└── README.md           # 说明文档
```

## 技术栈

- Swift 5
- AppKit
- LaunchAgent（开机自启）
- 无需额外依赖

## 注意事项

- 首次安装需要管理员权限
- 如果菜单栏没有显示图标，检查是否被隐藏
- 可以通过 `launchctl list | grep statusbartimer` 查看自启动状态
- 时间格式只显示天数（如 "30 天"），不显示小时和分钟
