import SwiftUI

/// Settings panel for customizing Pomodoro durations and behavior
struct SettingsView: View {
    @EnvironmentObject var timerEngine: TimerEngine
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header
            Text("Settings")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.primary)
            
            Divider()
            
            // Duration settings
            durationSettings
            
            Divider()
            
            // Behavior settings
            behaviorSettings
            
            Divider()
            
            // Footer with quit button
            footer
        }
        .padding(20)
    }
    
    // MARK: - Subviews
    
    private var durationSettings: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Durations")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.secondary)
            
            // Work duration
            DurationSlider(
                label: "Focus",
                value: Binding(
                    get: { timerEngine.workDuration },
                    set: { timerEngine.workDuration = $0; timerEngine.settingsDidChange() }
                ),
                range: 5...60,
                icon: "timer",
                color: PomodoroPhase.work.color
            )
            
            // Short break duration
            DurationSlider(
                label: "Short Break",
                value: Binding(
                    get: { timerEngine.shortBreakDuration },
                    set: { timerEngine.shortBreakDuration = $0; timerEngine.settingsDidChange() }
                ),
                range: 1...30,
                icon: "cup.and.saucer.fill",
                color: PomodoroPhase.shortBreak.color
            )
            
            // Long break duration
            DurationSlider(
                label: "Long Break",
                value: Binding(
                    get: { timerEngine.longBreakDuration },
                    set: { timerEngine.longBreakDuration = $0; timerEngine.settingsDidChange() }
                ),
                range: 5...60,
                icon: "moon.fill",
                color: PomodoroPhase.longBreak.color
            )
            
            // Sessions until long break
            HStack {
                Image(systemName: "repeat")
                    .foregroundColor(.orange)
                    .frame(width: 20)
                Text("Sessions until long break")
                    .font(.system(size: 12))
                Spacer()
                Picker("", selection: Binding(
                    get: { timerEngine.sessionsUntilLongBreak },
                    set: { timerEngine.sessionsUntilLongBreak = $0 }
                )) {
                    ForEach(2...8, id: \.self) { num in
                        Text("\(num)").tag(num)
                    }
                }
                .pickerStyle(.menu)
                .frame(width: 60)
            }
        }
    }
    
    private var behaviorSettings: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Behavior")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.secondary)
            
            Toggle(isOn: $timerEngine.soundEnabled) {
                HStack {
                    Image(systemName: "speaker.wave.2.fill")
                        .foregroundColor(.purple)
                        .frame(width: 20)
                    Text("Sound notifications")
                        .font(.system(size: 12))
                }
            }
            .toggleStyle(.switch)
            .controlSize(.small)
            
            Toggle(isOn: $timerEngine.autoStartBreaks) {
                HStack {
                    Image(systemName: "arrow.right.circle.fill")
                        .foregroundColor(.green)
                        .frame(width: 20)
                    Text("Auto-start breaks")
                        .font(.system(size: 12))
                }
            }
            .toggleStyle(.switch)
            .controlSize(.small)
            
            Toggle(isOn: $timerEngine.autoStartWork) {
                HStack {
                    Image(systemName: "arrow.right.circle.fill")
                        .foregroundColor(.red)
                        .frame(width: 20)
                    Text("Auto-start work sessions")
                        .font(.system(size: 12))
                }
            }
            .toggleStyle(.switch)
            .controlSize(.small)
        }
    }
    
    private var footer: some View {
        HStack {
            Text("Pomodoro Widget v1.0")
                .font(.system(size: 10))
                .foregroundColor(.secondary)
            
            Spacer()
            
            Button(action: { NSApplication.shared.terminate(nil) }) {
                Text("Quit")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.secondary)
            }
            .buttonStyle(.plain)
        }
    }
}

/// Slider component for duration settings
struct DurationSlider: View {
    let label: String
    @Binding var value: Int
    let range: ClosedRange<Int>
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .frame(width: 20)
                Text(label)
                    .font(.system(size: 12))
                Spacer()
                Text("\(value) min")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)
                    .frame(width: 50, alignment: .trailing)
            }
            
            Slider(
                value: Binding(
                    get: { Double(value) },
                    set: { value = Int($0) }
                ),
                in: Double(range.lowerBound)...Double(range.upperBound),
                step: 1
            )
            .tint(color)
            .controlSize(.small)
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(TimerEngine())
        .frame(width: 280)
}
