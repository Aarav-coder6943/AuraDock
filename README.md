# Aura Dock

A fullscreen desktop launcher and dock for Windows built with Flutter. Aura Dock replaces the taskbar experience with an always-on-top glass panel: launch apps, search, run quick actions, and keep clock, weather and system widgets one keystroke away.


## Screenshots

![Aura Dock - desktop dock overlay](docs/screenshots/aura_dock.png)

## Features

- **App grid & dock** — discovered installed applications with category tabs and search
- **AI panel** — assistant panel backed by `ai_service.dart` (bring your own key/config)
- **Quick actions** — launchers and system shortcuts from an overlay
- **Widgets** — clock, weather and system-info panels
- **Settings & themes** — theme picker, app editing, persistent storage
- **Always-on-top fullscreen shell** — hidden titlebar, frameless window (via `window_manager`)

## Tech Stack

Flutter / Dart (Riverpod providers, `window_manager`, Windows target)

## Getting Started

```bash
flutter pub get
flutter run -d windows
```

Or double-click `Launch Aura Dock.bat`.

## Project Layout

```
Aura_Dock/
├── lib/
│   ├── main.dart / app.dart
│   ├── core/            # constants, theme, utils, shared widgets (glass card, shimmer)
│   ├── data/            # models, Riverpod providers, services (AI, app discovery, storage)
│   ├── domain/          # repositories (apps, settings, system)
│   └── presentation/    # home, dock, search, AI panel, settings, widgets
├── assets/
├── test/
└── windows/             # Windows runner
```

## Status

Early development — the core shell, app grid and panels work; expect rough edges.

---

**About the author:** I'm Aarav, a 15-year-old developer, and this project is one of my self-taught experiments. Found a bug or have an idea? Open an issue — I'd love to hear it.