# Pomodoro Widget Research

## Overview

This document captures the research findings for building a native macOS menu bar Pomodoro widget with a clean aesthetic and customizable timer settings.

---

## Framework Comparison

### Recommended: Swift + SwiftUI (Native)

| Aspect | Rating | Notes |
|--------|--------|-------|
| **Performance** | ★★★★★ | Native execution, minimal CPU/memory usage |
| **Native Feel** | ★★★★★ | Seamless macOS integration |
| **App Size** | ★★★★★ | Small binary (~5-15MB) |
| **Menu Bar Support** | ★★★★★ | `MenuBarExtra` API is purpose-built |
| **Development Speed** | ★★★☆☆ | Learning curve for non-Swift developers |

**Key API: `MenuBarExtra`** (macOS 13+)
- Dedicated SwiftUI scene for menu bar utilities
- Supports `.menu` style (dropdown) and `.window` style (popover)
- Native look and feel automatically

### Alternative: Electron (Not Recommended)

| Aspect | Rating | Notes |
|--------|--------|-------|
| **Performance** | ★★☆☆☆ | Higher memory usage (~100MB+) |
| **Native Feel** | ★★☆☆☆ | Often feels non-native |
| **App Size** | ★☆☆☆☆ | Large bundle size (~150MB+) |
| **Cross-Platform** | ★★★★★ | Windows, macOS, Linux |
| **Development Speed** | ★★★★☆ | Familiar web technologies |

> [!IMPORTANT]
> **Verdict**: For a macOS-only menu bar timer, **Swift/SwiftUI is the clear choice**. Timer apps need to be lightweight, responsive, and consume minimal resources—areas where Swift excels.

---

## Existing Pomodoro Apps (Design Inspiration)

### 1. TomatoBar
- **Style**: Minimalist, clean
- **Features**: Configurable intervals, optional sounds, discreet notifications
- **Takeaway**: Simple icon in menu bar, popover for controls

### 2. DialFocus
- **Style**: Physical dial emulation
- **Features**: Menu bar or floating window mode
- **Takeaway**: Intuitive, tactile UI metaphor

### 3. Be Focused Pro
- **Style**: Lightweight, traditional
- **Features**: Task lists, iOS sync
- **Takeaway**: Cross-device sync is a nice-to-have

### 4. Focused Work
- **Style**: Versatile, customizable
- **Features**: Session templates (Pomodoro, Flowmodoro), distraction blocker, statistics
- **Takeaway**: Power users appreciate customization options

### 5. Flow & Tadam
- **Style**: Sleek, modern
- **Takeaway**: Clean typography and modern aesthetic

---

## Technical Architecture

### Core Components

```
┌──────────────────────────────────────────────────────────┐
│                    PomodoroWidgetApp                     │
│                  (SwiftUI App Entry)                     │
└──────────────────────────────────────────────────────────┘
                            │
                            ▼
┌──────────────────────────────────────────────────────────┐
│                     MenuBarExtra                         │
│            (Menu bar icon + popover window)              │
└──────────────────────────────────────────────────────────┘
                            │
            ┌───────────────┼───────────────┐
            ▼               ▼               ▼
     ┌──────────┐    ┌──────────┐    ┌──────────┐
     │  Timer   │    │ Settings │    │   UI     │
     │  Engine  │    │  Store   │    │  Views   │
     └──────────┘    └──────────┘    └──────────┘
```

### Key Technologies

| Component | Technology | Purpose |
|-----------|------------|---------|
| **UI Framework** | SwiftUI | Declarative UI, modern syntax |
| **Menu Bar** | `MenuBarExtra` | Native menu bar integration |
| **Settings Storage** | `@AppStorage` / `UserDefaults` | Persist user preferences |
| **Timer** | `Timer.publish()` | Reliable countdown timing |
| **Notifications** | `UserNotifications` | Break/session alerts |
| **Audio** | `AVFoundation` | Optional sound effects |

### Popover Window Style

```swift
@main
struct PomodoroWidgetApp: App {
    var body: some Scene {
        MenuBarExtra("Pomodoro", systemImage: "timer") {
            ContentView()
        }
        .menuBarExtraStyle(.window)
    }
}
```

---

## Customization Features

### User-Configurable Settings

Using `@AppStorage` for automatic persistence:

| Setting | Default | Type | Description |
|---------|---------|------|-------------|
| Work Duration | 25 min | `Int` | Focus session length |
| Short Break | 5 min | `Int` | Break between sessions |
| Long Break | 15 min | `Int` | Break after 4 sessions |
| Sessions Until Long Break | 4 | `Int` | Pomodoro cycles |
| Sound Enabled | `true` | `Bool` | Audio notifications |
| Auto-start Breaks | `false` | `Bool` | Automatically start break timer |
| Auto-start Work | `false` | `Bool` | Automatically start next session |

### Example Implementation

```swift
class SettingsStore: ObservableObject {
    @AppStorage("workDuration") var workDuration: Int = 25
    @AppStorage("shortBreakDuration") var shortBreakDuration: Int = 5
    @AppStorage("longBreakDuration") var longBreakDuration: Int = 15
    @AppStorage("sessionsUntilLongBreak") var sessionsUntilLongBreak: Int = 4
    @AppStorage("soundEnabled") var soundEnabled: Bool = true
    @AppStorage("autoStartBreaks") var autoStartBreaks: Bool = false
    @AppStorage("autoStartWork") var autoStartWork: Bool = false
}
```

---

## Clean Aesthetic Design Principles

### Visual Design Goals

1. **Minimalist Interface**: Only show essential information
2. **Dark Mode Support**: Native dark/light mode adaptation
3. **Subtle Animations**: Smooth transitions, not distracting
4. **Clear Typography**: SF Pro font (system default)
5. **Semantic Colors**: Use system colors that adapt automatically

### UI Mockup Concept

```
┌─────────────────────────────┐
│     🍅  Focus Session       │
│                             │
│         25:00               │  ← Large, centered timer
│                             │
│    ●━━━━━━━━━━○────────     │  ← Progress ring/bar
│                             │
│   [ Start ]  [ Settings ]   │  ← Primary actions
│                             │
│   Session 1 of 4            │  ← Status indicator
└─────────────────────────────┘
```

### Color Palette (Suggested)

| State | Color | Usage |
|-------|-------|-------|
| Focus/Work | Tomato Red (`#FF6347`) | Timer highlight, icon |
| Short Break | Soft Green (`#4CAF50`) | Break indicator |
| Long Break | Calm Blue (`#2196F3`) | Long break state |
| Background | System Background | Native adaptation |
| Text | System Label | Automatic contrast |

---

## Project Structure

```
PomodoroWidget/
├── PomodoroWidgetApp.swift        # App entry point
├── Views/
│   ├── ContentView.swift          # Main popover view
│   ├── TimerView.swift            # Timer display
│   ├── ControlsView.swift         # Start/pause/reset
│   └── SettingsView.swift         # Preferences panel
├── Models/
│   ├── TimerEngine.swift          # Timer logic
│   ├── SettingsStore.swift        # UserDefaults wrapper
│   └── PomodoroState.swift        # State management
├── Resources/
│   ├── Assets.xcassets            # App icons, colors
│   └── Sounds/                    # Notification sounds
└── Info.plist                     # App configuration
```

---

## Requirements

| Requirement | Minimum |
|-------------|---------|
| **macOS** | 13.0 (Ventura) |
| **Xcode** | 14.0+ |
| **Swift** | 5.7+ |

> [!NOTE]
> macOS 13+ is required for `MenuBarExtra` API. For older macOS support, `NSStatusItem` with `NSPopover` would be needed.

---

## Distribution Options

### 1. Direct Download
- Build and notarize the app
- Distribute via GitHub Releases or personal website

### 2. Mac App Store
- Requires Apple Developer account ($99/year)
- Additional sandboxing requirements
- Broader reach and automatic updates

### 3. Homebrew Cask
- Popular for developer tools
- Easy installation: `brew install --cask pomodoro-widget`

---

## References

- [Apple MenuBarExtra Documentation](https://developer.apple.com/documentation/swiftui/menubarsextra)
- [TomatoBar on GitHub](https://github.com/ivoronin/TomatoBar)
- [SwiftUI Menu Bar App Tutorial](https://www.kodeco.com)
- [UserDefaults Best Practices](https://developer.apple.com/documentation/foundation/userdefaults)
