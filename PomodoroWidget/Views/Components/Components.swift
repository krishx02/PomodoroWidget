import SwiftUI

/// Circular progress indicator for the timer
struct CircularProgressView: View {
    let progress: Double
    let color: Color
    let lineWidth: CGFloat
    
    init(progress: Double, color: Color, lineWidth: CGFloat = 8) {
        self.progress = progress
        self.color = color
        self.lineWidth = lineWidth
    }
    
    var body: some View {
        ZStack {
            // Background circle
            Circle()
                .stroke(
                    color.opacity(0.2),
                    lineWidth: lineWidth
                )
            
            // Progress arc
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    color,
                    style: StrokeStyle(
                        lineWidth: lineWidth,
                        lineCap: .round
                    )
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.3), value: progress)
        }
    }
}

/// Styled button for timer controls
struct TimerButton: View {
    let title: String
    let icon: String
    let action: () -> Void
    var isPrimary: Bool = false
    var color: Color = .accentColor
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .semibold))
                Text(title)
                    .font(.system(size: 13, weight: .medium))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                isPrimary ? color : color.opacity(0.15)
            )
            .foregroundColor(
                isPrimary ? .white : color
            )
            .cornerRadius(8)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(spacing: 20) {
        CircularProgressView(progress: 0.65, color: .red)
            .frame(width: 100, height: 100)
        
        HStack {
            TimerButton(title: "Start", icon: "play.fill", action: {}, isPrimary: true, color: .red)
            TimerButton(title: "Reset", icon: "arrow.counterclockwise", action: {}, color: .red)
        }
    }
    .padding()
}
