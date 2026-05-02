# 🐧 Penguin Pomodoro

A minimalist Pomodoro timer built with Flutter Web, featuring an adorable animated penguin that studies alongside you.

**Live Demo →** [penguin-pomodoro.vercel.app](https://penguin-pomodoro.vercel.app)

---

## ✨ Features

- **Animated Penguin** — the penguin reacts to your session state
  - 📚 Studying at desk during Focus time
  - 🚶 Walking away during Break time
  - 👋 Greeting animation on app launch
- **Pomodoro Timer** — 25 min focus / 5 min break (fully customizable)
- **Session Counter** — tracks completed sessions with 🍅
- **Settings** — adjust focus & break durations via sliders
- **Responsive** — works on all screen sizes

---

## 🛠️ Tech Stack

| Layer | Tech |
|---|---|
| Framework | Flutter Web |
| State Management | Riverpod 2.5 |
| Video Player | video_player |
| Typography | Google Fonts (Inter + Space Grotesk) |
| Hosting | Vercel |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.11.0`
- Chrome browser

### Run locally

```bash
git clone https://github.com/ainzo/penguin-pomodoro.git
cd penguin-pomodoro
flutter pub get
flutter run -d chrome
```

### Build for web

```bash
flutter build web --release
```

### Deploy to Vercel

```bash
cd build/web
vercel --prod
```

---

## 📁 Project Structure

```
lib/
├── main.dart
├── core/
│   └── providers/
│       └── timer_provider.dart      # Riverpod timer state
└── features/
    ├── splash/
    │   └── splash_screen.dart       # Greeting screen
    └── home/
        ├── home_screen.dart         # Main Pomodoro screen
        └── widgets/
            ├── penguin_animation_widget.dart
            ├── timer_display_widget.dart
            ├── control_buttons_widget.dart
            ├── session_counter_widget.dart
            └── settings_dialog.dart

assets/
└── videos/
    ├── penguin_focus.mp4            # Study animation
    ├── penguin_break.mp4            # Break animation
    └── penguin_greeting.mp4         # Splash animation
```

---

## ⚙️ Timer States

| State | Penguin | Timer |
|---|---|---|
| **Idle** | Still | 25:00 |
| **Focus** | Studying at desk 📚 | Counting down |
| **Break** | Walking away 🚶 | Counting down |
| **Paused** | Still | Frozen |

---

Made with 💙 and Flutter
