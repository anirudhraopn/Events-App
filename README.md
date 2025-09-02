# Events App

A new Flutter project.


## ✨ Highlights

- 🏗 **Bloc State Management** for predictable and scalable app state  
- 🧭 **Nested Navigation** implemented without external packages  
- 🔐 **Secure API Key Handling** using `--dart-define`  
- 🖼 **Slideshow Feature** in the **Photos** screen
- ✅ **Widget Tests** for Like/Unlike image functionality  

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