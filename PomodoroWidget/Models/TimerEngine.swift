import SwiftUI
import Combine

/// Core timer engine managing countdown logic and phase transitions
@MainActor
class TimerEngine: ObservableObject {
    // MARK: - Published State
    @Published var timeRemaining: Int = 25 * 60  // In seconds
    @Published var isRunning: Bool = false
    @Published var currentPhase: PomodoroPhase = .work
    @Published var completedSessions: Int = 0
    
    // MARK: - Settings
    @AppStorage("workDuration") var workDuration: Int = 25
    @AppStorage("shortBreakDuration") var shortBreakDuration: Int = 5
    @AppStorage("longBreakDuration") var longBreakDuration: Int = 15
    @AppStorage("sessionsUntilLongBreak") var sessionsUntilLongBreak: Int = 4
    @AppStorage("autoStartBreaks") var autoStartBreaks: Bool = false
    @AppStorage("autoStartWork") var autoStartWork: Bool = false
    @AppStorage("soundEnabled") var soundEnabled: Bool = true
    
    // MARK: - Private
    private var timer: AnyCancellable?
    private let notificationManager = NotificationManager()
    
    // MARK: - Computed Properties
    
    /// Total duration for the current phase in seconds
    var totalDuration: Int {
        switch currentPhase {
        case .work: return workDuration * 60
        case .shortBreak: return shortBreakDuration * 60
        case .longBreak: return longBreakDuration * 60
        }
    }
    
    /// Progress from 0.0 to 1.0
    var progress: Double {
        guard totalDuration > 0 else { return 0 }
        return Double(totalDuration - timeRemaining) / Double(totalDuration)
    }
    
    /// Formatted time string (MM:SS)
    var timeString: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    /// Menu bar title showing remaining time
    var menuBarTitle: String {
        if isRunning || timeRemaining != totalDuration {
            return timeString
        }
        return "Pomodoro"
    }
    
    /// Menu bar icon based on current phase
    var menuBarIcon: String {
        currentPhase.icon
    }
    
    // MARK: - Initialization
    
    init() {
        resetTimer()
        notificationManager.requestPermission()
    }
    
    // MARK: - Timer Controls
    
    func start() {
        guard !isRunning else { return }
        isRunning = true
        
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }
    
    func pause() {
        isRunning = false
        timer?.cancel()
        timer = nil
    }
    
    func reset() {
        pause()
        resetTimer()
    }
    
    func skip() {
        pause()
        transitionToNextPhase()
    }
    
    func toggleRunning() {
        if isRunning {
            pause()
        } else {
            start()
        }
    }
    
    // MARK: - Private Methods
    
    private func tick() {
        guard timeRemaining > 0 else {
            handlePhaseComplete()
            return
        }
        timeRemaining -= 1
        
        if timeRemaining == 0 {
            handlePhaseComplete()
        }
    }
    
    private func handlePhaseComplete() {
        pause()
        
        // Send notification
        notificationManager.sendNotification(for: currentPhase, soundEnabled: soundEnabled)
        
        // Track completed work sessions
        if currentPhase == .work {
            completedSessions += 1
        }
        
        transitionToNextPhase()
        
        // Auto-start if enabled
        let shouldAutoStart = (currentPhase == .work && autoStartWork) ||
                              (currentPhase != .work && autoStartBreaks)
        if shouldAutoStart {
            start()
        }
    }
    
    private func transitionToNextPhase() {
        switch currentPhase {
        case .work:
            // After work, take a break
            if completedSessions >= sessionsUntilLongBreak {
                currentPhase = .longBreak
                completedSessions = 0
            } else {
                currentPhase = .shortBreak
            }
        case .shortBreak, .longBreak:
            // After break, back to work
            currentPhase = .work
        }
        
        resetTimer()
    }
    
    private func resetTimer() {
        timeRemaining = totalDuration
    }
    
    /// Called when settings change to update the timer if not running
    func settingsDidChange() {
        if !isRunning {
            resetTimer()
        }
    }
}
