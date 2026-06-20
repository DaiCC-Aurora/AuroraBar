#!/usr/bin/env swift

import Foundation
import AppKit

// ==================== 配置区域 ====================
let countdownTargetDate = DateComponents(calendar: Calendar.current, year: 2027, month: 6, day: 7, hour: 0, minute: 0, second: 0).date!
let stopwatchStartDate = DateComponents(calendar: Calendar.current, year: 2024, month: 6, day: 6, hour: 0, minute: 0, second: 0).date!
let scrollInterval: TimeInterval = 30.0
// ================================================

class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem?
    private var currentIndex = 0
    
    private let timers: [(name: String, type: TimerType, startDate: Date, endDate: Date?)]
    
    enum TimerType {
        case countdown
        case stopwatch
    }
    
    private var scrollTimer: DispatchSourceTimer?
    
    override init() {
        self.timers = [
            ("高考", .countdown, Date(), countdownTargetDate),
            ("已经", .stopwatch, stopwatchStartDate, nil)
        ]
        super.init()
    }
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        setupStatusItem()
        startScrollTimer()
    }
    
    private func setupStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem?.button?.action = #selector(toggleMenu)
        statusItem?.button?.target = self
        updateDisplay()
    }
    
    private func startScrollTimer() {
        scrollTimer = DispatchSource.makeTimerSource(queue: DispatchQueue.main)
        
        scrollTimer?.schedule(deadline: .now() + scrollInterval, repeating: scrollInterval)
        scrollTimer?.setEventHandler { [weak self] in
            guard let self = self else { return }
            self.currentIndex = (self.currentIndex + 1) % self.timers.count
            self.updateDisplay()
        }
        scrollTimer?.resume()
    }
    
    private func formatDays(_ seconds: TimeInterval) -> String {
        let days = Int(abs(seconds)) / 86400
        return "\(days)天"
    }
    
    private func getTimeDifference(for timer: (name: String, type: TimerType, startDate: Date, endDate: Date?)) -> TimeInterval {
        switch timer.type {
        case .countdown:
            return timer.endDate!.timeIntervalSince(Date())
        case .stopwatch:
            return Date().timeIntervalSince(timer.startDate)
        }
    }
    
    private func updateDisplay() {
        guard !timers.isEmpty, let button = statusItem?.button else { return }
        let timer = timers[currentIndex]
        let timeDiff = getTimeDifference(for: timer)
        let daysText = formatDays(timeDiff)
        let emoji = timer.type == .countdown ? "⏳" : "⏱️"
        button.title = "\(emoji) \(timer.name): \(daysText)"
    }
    
    @objc private func toggleMenu() {
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "状态栏计时器", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        
        for timer in timers {
            let timeDiff = getTimeDifference(for: timer)
            let daysText = formatDays(timeDiff)
            let emoji = timer.type == .countdown ? "⏳" : "⏱️"
            menu.addItem(NSMenuItem(title: "\(emoji) \(timer.name): \(daysText)", action: nil, keyEquivalent: ""))
        }
        
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "退出", action: #selector(quitApp), keyEquivalent: "q"))
        statusItem?.menu = menu
    }
    
    @objc private func quitApp() {
        scrollTimer?.cancel()
        NSApp.terminate(nil)
    }
}


let app = NSApplication.shared
app.setActivationPolicy(.accessory)
app.activate(ignoringOtherApps: true)

let delegate = AppDelegate()
app.delegate = delegate
app.run()
