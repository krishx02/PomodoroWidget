import SwiftUI

/// Main content view with tab navigation between Timer and Settings
struct ContentView: View {
    @EnvironmentObject var timerEngine: TimerEngine
    @State private var selectedTab: Tab = .timer
    
    enum Tab {
        case timer
        case settings
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Tab bar
            tabBar
            
            Divider()
            
            // Tab content
            Group {
                switch selectedTab {
                case .timer:
                    TimerView()
                case .settings:
                    SettingsView()
                }
            }
        }
        .frame(width: 280)
        .background(Color(NSColor.windowBackgroundColor))
    }
    
    private var tabBar: some View {
        HStack(spacing: 0) {
            TabButton(
                title: "Timer",
                icon: "timer",
                isSelected: selectedTab == .timer,
                action: { selectedTab = .timer }
            )
            
            TabButton(
                title: "Settings",
                icon: "gearshape.fill",
                isSelected: selectedTab == .settings,
                action: { selectedTab = .settings }
            )
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
    }
}

/// Tab button component
struct TabButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 11))
                Text(title)
                    .font(.system(size: 12, weight: .medium))
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(isSelected ? Color.accentColor.opacity(0.15) : Color.clear)
            .foregroundColor(isSelected ? .accentColor : .secondary)
            .cornerRadius(6)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ContentView()
        .environmentObject(TimerEngine())
}
