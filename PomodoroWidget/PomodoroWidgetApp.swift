import SwiftUI

/// Main app entry point using MenuBarExtra for menu bar integration
@main
struct PomodoroWidgetApp: App {
    @StateObject private var timerEngine = TimerEngine()
    
    var body: some Scene {
        // Menu bar item with popover window
        MenuBarExtra {
            ContentView()
                .environmentObject(timerEngine)
        } label: {
            // Dynamic label showing timer state
            HStack(spacing: 4) {
                Image(systemName: timerEngine.currentPhase.icon)
                if timerEngine.isRunning || timerEngine.timeRemaining != timerEngine.totalDuration {
                    Text(timerEngine.timeString)
                        .monospacedDigit()
                }
            }
        }
        .menuBarExtraStyle(.window)
    }
}
