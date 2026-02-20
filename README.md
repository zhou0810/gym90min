# Gym 90 Min

A SwiftUI iOS app that guides you through a 90-minute gym workout: 30 minutes of conditioning with meditative music, followed by 60 minutes of running with upbeat music and scenic YouTube videos.

## Screenshots

| Home | Conditioning | Running | Complete |
|------|-------------|---------|----------|
| ![Home](screenshots/home.png) | ![Conditioning](screenshots/conditioning.png) | ![Running](screenshots/running.png) | ![Complete](screenshots/complete.png) |

## Features

- **Three workout modes** — Full 90-min, Conditioning only (30 min), or Running only (60 min)
- **Automatic phase transitions** — Full mode crossfades from calm to upbeat music when switching phases
- **Circular countdown timer** — Animated progress ring with MM:SS display
- **Background audio** — AVAudioPlayer with looping and crossfade between phases
- **Scenic YouTube videos** — Embedded running videos (mountain trails, forests, coastal paths) with a video picker
- **Exercise gallery** — Browse 6 exercises across 3 categories (Conditioning, Hip Work, Core Work)
- **URL scheme** — Deep link into any workout mode via `gym90min://start?mode=full|conditioning|running`

## Requirements

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

## Getting Started

1. Clone the repo
   ```
   git clone https://github.com/zhou0810/gym90min.git
   ```
2. Open `Gym90Min.xcodeproj` in Xcode
3. Select an iOS Simulator or device target
4. Build and run (Cmd+R)

### Optional: Add Music

Drop MP3 files into `Gym90Min/Resources/Music/` and add them to the Xcode project:
- `calm-ambient.mp3` — Meditative music for the conditioning phase
- `upbeat-running.mp3` — Energetic music for the running phase

The app runs fine without music files — it logs a message and continues.

## Project Structure

```
Gym90Min/
├── Gym90MinApp.swift                 # App entry point + URL scheme handler
├── Models/
│   ├── Exercise.swift                # Exercise model with categories
│   ├── WorkoutPhase.swift            # Conditioning / Running phase enum
│   ├── MusicTrack.swift              # Music file metadata
│   ├── YouTubeVideo.swift            # YouTube video ID + thumbnails
│   └── WorkoutSession.swift          # Session state + WorkoutMode enum
├── ViewModels/
│   ├── AudioManager.swift            # AVAudioPlayer singleton with crossfade
│   └── WorkoutViewModel.swift        # Timer, phase transitions, pause/resume
├── Views/
│   ├── HomeView.swift                # Main menu with workout mode cards
│   ├── WorkoutContainerView.swift    # Orchestrates workout flow
│   ├── ConditioningView.swift        # Timer + exercise cards + calm music
│   ├── RunningView.swift             # Timer + YouTube embed + upbeat music
│   ├── ExerciseGalleryView.swift     # Browse exercises by category
│   ├── ExerciseDetailView.swift      # Single exercise detail
│   ├── TimerDisplayView.swift        # Reusable circular countdown ring
│   └── YouTubePlayerView.swift       # WKWebView YouTube iframe embed
├── Utilities/
│   └── Constants.swift               # Durations, filenames, UI constants
└── Resources/
    ├── Assets.xcassets/              # App icon, accent color
    └── SampleData/exercises.json     # 6 sample exercises
```

## Debug Mode

In `DEBUG` builds, durations are shortened for quick testing:
- Conditioning: 30 seconds (instead of 30 minutes)
- Running: 60 seconds (instead of 60 minutes)

## License

MIT
