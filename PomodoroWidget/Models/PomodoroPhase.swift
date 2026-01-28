import SwiftUI

/// The Pomodoro phase states
enum PomodoroPhase: String, CaseIterable {
    case work = "Focus Session"
    case shortBreak = "Short Break"
    case longBreak = "Long Break"
    
    /// Icon for menu bar display
    var icon: String {
        switch self {
        case .work: return "timer"
        case .shortBreak: return "cup.and.saucer.fill"
        case .longBreak: return "moon.fill"
        }
    }
    
    /// Color for the phase
    var color: Color {
        switch self {
        case .work: return Color(red: 0.91, green: 0.27, blue: 0.27) // Tomato red
        case .shortBreak: return Color(red: 0.30, green: 0.69, blue: 0.31) // Green
        case .longBreak: return Color(red: 0.13, green: 0.59, blue: 0.95) // Blue
        }
    }
}
