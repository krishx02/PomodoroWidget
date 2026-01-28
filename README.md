# 🍅 Pomodoro Widget

A beautiful, native macOS menu bar Pomodoro timer with customizable work sessions and breaks.

![macOS](https://img.shields.io/badge/macOS-13.0+-red?style=flat-square&logo=apple)
![Swift](https://img.shields.io/badge/Swift-5.0+-orange?style=flat-square&logo=swift)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

## Features

✨ **Clean, Minimal Design** — Distraction-free interface that lives in your menu bar

⏱️ **Customizable Timers** — Adjust work sessions (5-60 min), short breaks (1-30 min), and long breaks (5-60 min)

🔄 **Smart Session Tracking** — Automatically cycles through 4 pomodoros before a long break

🔔 **Native Notifications** — macOS notifications when sessions complete

🌙 **Dark Mode Support** — Adapts seamlessly to your system appearance

⚡ **Lightweight** — Native Swift, minimal resource usage

## Screenshots

*Coming soon!*

## Requirements

- macOS 13.0 (Ventura) or later
- Xcode 14.0+ (for building)

## Installation

### Option 1: Build from Source

1. Clone the repository:
   ```bash
   git clone https://github.com/krishg/PomodoroWidget.git
   cd PomodoroWidget
   ```

2. Open in Xcode:
   ```bash
   open PomodoroWidget.xcodeproj
   ```

3. Build and run (⌘R)

### Option 2: Download Release

*Coming soon to GitHub Releases!*

## Usage

1. **Start a Focus Session** — Click the tomato icon in your menu bar, then click "Start"
2. **Customize Settings** — Switch to the Settings tab to adjust durations
3. **Track Progress** — Watch the circular progress ring and session dots
4. **Take Breaks** — The timer automatically switches between work and break modes

## Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| Click menu bar icon | Open/close popover |

## Settings

| Setting | Default | Range |
|---------|---------|-------|
| Focus Duration | 25 min | 5-60 min |
| Short Break | 5 min | 1-30 min |
| Long Break | 15 min | 5-60 min |
| Sessions Until Long Break | 4 | 2-8 |

## Tech Stack

- **SwiftUI** — Modern declarative UI framework
- **MenuBarExtra** — Native menu bar integration
- **UserDefaults** — Settings persistence via `@AppStorage`
- **UserNotifications** — System notification support

## Project Structure

```
PomodoroWidget/
├── PomodoroWidgetApp.swift      # App entry with MenuBarExtra
├── Views/
│   ├── ContentView.swift        # Main container with tabs
│   ├── TimerView.swift          # Timer display & controls
│   ├── SettingsView.swift       # Settings panel
│   └── Components/
│       └── Components.swift     # Reusable UI components
├── Models/
│   ├── TimerEngine.swift        # Core timer logic
│   ├── PomodoroPhase.swift      # Phase enum & colors
│   └── NotificationManager.swift # Notification handling
└── Resources/
    └── Assets.xcassets          # App icons & colors
```

## Contributing

Contributions are welcome! Please open an issue or submit a pull request.

## License

MIT License — see [LICENSE](LICENSE) for details.

---

Made with ❤️ and 🍅
