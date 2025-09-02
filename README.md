# event_gallery

A new Flutter project.

## Getting Started
Flutter Version : 3.32.8

## Setup
### Flutter Clean & Get Packages
```bash
flutter clean
flutter pub get
```

### Run the App
```bash
flutter run --dart-define=MOCK_API_KEY=<API Key>
```

### In VS Code
Add this configuration in `.vscode/launch.json`:
```jsonc
"configurations": [
    {
        "name": "event_gallery",
        "request": "launch",
        "type": "dart",
        "args": ["--dart-define=MOCK_API_KEY=<MOCKAPI.IO Api key>"]
    }
]
```
