import Foundation
import UserNotifications

/// Manages system notifications for phase transitions
class NotificationManager {
    
    /// Request notification permission from the user
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Notification permission error: \(error.localizedDescription)")
            }
        }
    }
    
    /// Send a notification when a phase completes
    func sendNotification(for completedPhase: PomodoroPhase, soundEnabled: Bool) {
        let content = UNMutableNotificationContent()
        
        switch completedPhase {
        case .work:
            content.title = "Focus Session Complete! 🍅"
            content.body = "Great work! Time for a well-deserved break."
        case .shortBreak:
            content.title = "Break Over!"
            content.body = "Ready to focus? Let's start another session."
        case .longBreak:
            content.title = "Long Break Complete!"
            content.body = "Feeling refreshed? Time to get back to work!"
        }
        
        if soundEnabled {
            content.sound = .default
        }
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil  // Deliver immediately
        )
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to send notification: \(error.localizedDescription)")
            }
        }
    }
}
