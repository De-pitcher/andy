# Andy - AI Voice Assistant for Android

Andy is a Siri-like voice assistant built with Flutter for Android. Have natural conversations using your voice and get intelligent AI responses powered by OpenAI's ChatGPT.

## 🎯 Current Status: MVP 1 Complete

**MVP 1 Features:**
- 🎤 Tap-to-talk voice input
- 🤖 AI-powered conversations (OpenAI GPT-4)
- 🔊 Text-to-speech responses
- 💬 Real-time chat interface
- ⚡ Fast and responsive

## 📋 Prerequisites

- Flutter SDK 3.22.x or higher
- Dart 3.8.0 or higher  
- Android Studio / VS Code
- Android device or emulator
- OpenAI API key ([Get one here](https://platform.openai.com/api-keys))

## 🚀 Quick Start

### 1. Clone the Repository

```bash
cd C:\Users\sam\Documents\sparkz\andy
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Get OpenAI API Key

1. Sign up at [OpenAI Platform](https://platform.openai.com/)
2. Navigate to [API Keys](https://platform.openai.com/api-keys)
3. Create a new secret key
4. Copy the key (you won't be able to see it again!)

### 4. Run the App

Run with your OpenAI API key:

```bash
flutter run --dart-define=OPENAI_API_KEY=your_api_key_here
```

Or for easier repeated runs, create a file `.env` (add to `.gitignore`):
```
OPENAI_API_KEY=sk-your-key-here
```

Then run:
```bash
flutter run --dart-define=OPENAI_API_KEY=$(cat .env | grep OPENAI_API_KEY | cut -d '=' -f2)
```

## 🎮 How to Use

1. **Launch the app** on your Android device
2. **Tap the microphone button** at the bottom
3. **Grant microphone permission** when prompted
4. **Speak your question or message**
5. **Wait for Andy's response** - it will be both displayed and spoken

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── app.dart                           # Root app widget
├── core/                              # Core utilities
│   ├── constants/                     # App-wide constants
│   ├── config/                        # Environment configuration
│   ├── errors/                        # Error handling
│   └── utils/                         # Helper utilities
├── features/                          # Feature modules
│   ├── chat/                          # Chat feature
│   │   ├── domain/                    # Business logic
│   │   ├── data/                      # Data layer
│   │   └── presentation/              # UI layer
│   └── voice/                         # Voice services
│       ├── domain/                    # Service interfaces
│       └── data/                      # Service implementations
└── shared/                            # Shared widgets

docs/                                  # Documentation
├── PLAN.md                            # Full MVP roadmap
├── ARCHITECTURE.md                    # Architecture guide
└── API_SETUP.md                       # API configuration guide
```

## 🏗️ Architecture

Andy uses **Clean Architecture** with **feature-based organization**:

- **Domain Layer**: Business logic, entities, repository interfaces
- **Data Layer**: Repository implementations, data sources, services
- **Presentation Layer**: UI, state management (Riverpod), widgets

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for details.

## 📦 Dependencies

**Core:**
- `flutter_riverpod ^2.6.1` - State management
- `speech_to_text ^6.6.2` - Speech recognition
- `flutter_tts ^3.8.5` - Text-to-speech
- `http ^1.5.0` - API calls
- `permission_handler ^11.3.1` - Permissions

**Utilities:**
- `equatable ^2.0.5` - Value equality
- `dartz ^0.10.1` - Functional programming
- `intl ^0.19.0` - Internationalization

## 🔑 API Configuration

### OpenAI API Costs

**GPT-4 Turbo Pricing:**
- Input: $0.01 per 1K tokens
- Output: $0.03 per 1K tokens
- Average conversation: ~$0.002-$0.01

**Free Tier:** New accounts get $5 credit (good for 500-2500 conversations)

**Cost-Saving Tip:** Use GPT-3.5 Turbo for testing (10x cheaper):
```dart
// In lib/core/constants/api_constants.dart, change:
static const String openAiModel = 'gpt-3.5-turbo';
```

See [docs/API_SETUP.md](docs/API_SETUP.md) for detailed configuration.

## 🛠️ Development

### Running in Debug Mode

```bash
flutter run --dart-define=OPENAI_API_KEY=your_key
```

### Running Tests

```bash
flutter test
```

### Analyzing Code

```bash
flutter analyze
```

### Building APK

```bash
flutter build apk --dart-define=OPENAI_API_KEY=your_key
```

## 📱 Permissions

**Android Permissions (MVP 1):**
- `INTERNET` - API communication
- `RECORD_AUDIO` - Voice input

Permissions are requested at runtime when needed.

## 🐛 Troubleshooting

### "Speech recognition not available"
- Ensure you're running on a physical device or emulator with Google services
- Grant microphone permission in app settings

### "Invalid API key"
- Verify your OpenAI API key is correct
- Check you've set up billing in your OpenAI account
- Ensure no extra spaces in the API key

### "No response from AI"
- Check your internet connection
- Verify API key has sufficient credits
- Check OpenAI status page

### Build Errors
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run --dart-define=OPENAI_API_KEY=your_key
```

## 🗺️ Roadmap

See [docs/PLAN.md](docs/PLAN.md) for the complete multi-MVP roadmap.

**Next Steps (MVP 2):**
- ✅ Persistent conversation history (Hive)
- ✅ Multi-turn context maintenance
- ✅ Voice animations
- ✅ Settings screen

**Future MVPs:**
- MVP 3: Commands (timer, weather, search)
- MVP 4: Device integration (calls, SMS, contacts)
- MVP 5: "Hey Andy" wake word
- MVP 6: Multi-language, cloud sync, routines

## 🤝 Contributing

This is a personal project, but suggestions and feedback are welcome!

## 📄 License

This project is for educational and personal use.

## 🙏 Acknowledgments

- OpenAI for ChatGPT API
- Flutter team for the amazing framework
- speech_to_text and flutter_tts package authors

---

**Built with ❤️ using Flutter**

Last Updated: March 24, 2026

