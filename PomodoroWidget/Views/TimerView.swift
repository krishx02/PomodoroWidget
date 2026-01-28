import SwiftUI

/// Main timer display view with countdown and controls
struct TimerView: View {
    @EnvironmentObject var timerEngine: TimerEngine
    
    var body: some View {
        VStack(spacing: 16) {
            // Phase indicator
            phaseIndicator
            
            // Timer display with progress ring
            timerDisplay
            
            // Control buttons
            controlButtons
            
            // Session counter
            sessionCounter
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
    
    // MARK: - Subviews
    
    private var phaseIndicator: some View {
        HStack(spacing: 6) {
            Image(systemName: timerEngine.currentPhase.icon)
                .font(.system(size: 14))
            Text(timerEngine.currentPhase.rawValue)
                .font(.system(size: 14, weight: .semibold))
        }
        .foregroundColor(timerEngine.currentPhase.color)
    }
    
    private var timerDisplay: some View {
        ZStack {
            // Progress ring
            CircularProgressView(
                progress: timerEngine.progress,
                color: timerEngine.currentPhase.color,
                lineWidth: 6
            )
            
            // Time text
            Text(timerEngine.timeString)
                .font(.system(size: 42, weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundColor(.primary)
        }
        .frame(width: 140, height: 140)
    }
    
    private var controlButtons: some View {
        HStack(spacing: 12) {
            // Start/Pause button
            TimerButton(
                title: timerEngine.isRunning ? "Pause" : "Start",
                icon: timerEngine.isRunning ? "pause.fill" : "play.fill",
                action: { timerEngine.toggleRunning() },
                isPrimary: true,
                color: timerEngine.currentPhase.color
            )
            
            // Reset button
            TimerButton(
                title: "Reset",
                icon: "arrow.counterclockwise",
                action: { timerEngine.reset() },
                color: timerEngine.currentPhase.color
            )
            
            // Skip button
            Button(action: { timerEngine.skip() }) {
                Image(systemName: "forward.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)
                    .padding(8)
                    .background(Color.secondary.opacity(0.1))
                    .cornerRadius(6)
            }
            .buttonStyle(.plain)
            .help("Skip to next phase")
        }
    }
    
    private var sessionCounter: some View {
        HStack(spacing: 4) {
            ForEach(0..<timerEngine.sessionsUntilLongBreak, id: \.self) { index in
                Circle()
                    .fill(index < timerEngine.completedSessions ? timerEngine.currentPhase.color : Color.secondary.opacity(0.3))
                    .frame(width: 8, height: 8)
            }
        }
        .padding(.top, 4)
    }
}

#Preview {
    TimerView()
        .environmentObject(TimerEngine())
        .frame(width: 260)
}
