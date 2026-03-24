# Andy - Architecture Documentation

## Overview

Andy uses **Clean Architecture** with **feature-based organization** to ensure scalability, testability, and maintainability.

---

## Architecture Layers

### 1. **Domain Layer** (Business Logic)
- **Entities:** Pure Dart classes representing business objects
- **Repository Interfaces:** Abstract contracts for data operations
- **Use Cases:** Single-responsibility business operations
- **No dependencies** on external frameworks or libraries

### 2. **Data Layer** (Data Management)
- **Models:** Data transfer objects (DTOs) with JSON serialization
- **Repository Implementations:** Concrete implementations of domain repositories
- **Data Sources:** Local (Hive, SharedPreferences) and Remote (APIs)
- **Depends on:** Domain layer interfaces

### 3. **Presentation Layer** (UI & State)
- **Screens:** Page-level UI components
- **Widgets:** Reusable UI components
- **Providers:** Riverpod state management
- **Depends on:** Domain layer (use cases and entities)

---

## Folder Structure

```
lib/
├── main.dart                         # App entry point
├── app.dart                          # Root app widget with providers
├── core/                             # Core utilities and constants
│   ├── constants/
│   │   ├── app_constants.dart       # App-wide constants
│   │   ├── api_constants.dart       # API endpoints and keys
│   │   └── theme_constants.dart     # Theme colors and styles
│   ├── errors/
│   │   ├── exceptions.dart          # Custom exceptions
│   │   └── failures.dart            # Failure types
│   ├── utils/
│   │   ├── logger.dart              # Logging utility
│   │   ├── permissions_helper.dart  # Permission management
│   │   └── audio_utils.dart         # Audio helpers
│   └── config/
│       └── env_config.dart          # Environment configuration
├── features/                         # Feature modules
│   ├── chat/                        # Main chat feature
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── message_model.dart
│   │   │   │   └── conversation_model.dart
│   │   │   ├── repositories/
│   │   │   │   └── conversation_repository_impl.dart
│   │   │   └── datasources/
│   │   │       └── local_datasource.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── message.dart
│   │   │   │   └── conversation.dart
│   │   │   ├── repositories/
│   │   │   │   └── conversation_repository.dart
│   │   │   └── usecases/
│   │   │       ├── send_message.dart
│   │   │       └── get_conversations.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── conversation_provider.dart
│   │       ├── screens/
│   │       │   ├── chat_screen.dart
│   │       │   └── conversations_screen.dart
│   │       └── widgets/
│   │           ├── message_bubble.dart
│   │           ├── microphone_button.dart
│   │           └── voice_animation.dart
│   ├── settings/                    # Settings feature
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   └── settings_screen.dart
│   │   │   └── providers/
│   │   │       └── settings_provider.dart
│   │   └── data/
│   │       └── repositories/
│   │           └── settings_repository.dart
│   └── voice/                       # Voice services feature
│       ├── data/
│       │   ├── services/
│       │   │   ├── speech_service_impl.dart
│       │   │   ├── tts_service_impl.dart
│       │   │   └── openai_service_impl.dart
│       │   └── repositories/
│       │       └── voice_repository_impl.dart
│       └── domain/
│           ├── repositories/
│           │   └── voice_repository.dart
│           └── services/
│               ├── speech_service.dart
│               ├── tts_service.dart
│               └── ai_service.dart
└── shared/                          # Shared widgets and utilities
    ├── widgets/
    │   ├── loading_indicator.dart
    │   └── error_message.dart
    └── extensions/
        └── context_extensions.dart
```

---

## Dependency Flow

```
Presentation Layer (UI)
    ↓ (depends on)
Domain Layer (Business Logic)
    ↑ (implemented by)
Data Layer (Data Management)
```

**Key Rules:**
- Domain layer has **NO** dependencies on other layers
- Data layer **implements** domain interfaces
- Presentation layer **depends on** domain abstractions
- Data flows: UI → Use Case → Repository → Data Source

---

## State Management with Riverpod

### Provider Types Used

1. **Provider:** Immutable, cached values (config, constants)
2. **StateProvider:** Simple mutable state (UI flags, toggles)
3. **StateNotifierProvider:** Complex state with logic (conversations, chat)
4. **FutureProvider:** Async data loading (API calls, database queries)
5. **StreamProvider:** Real-time data streams (STT results, AI responses)

### Example Provider Structure

```dart
// Domain entity
final voiceRepositoryProvider = Provider<VoiceRepository>((ref) {
  return VoiceRepositoryImpl(
    speechService: ref.read(speechServiceProvider),
    ttsService: ref.read(ttsServiceProvider),
  );
});

// Use case
final sendMessageProvider = Provider<SendMessage>((ref) {
  return SendMessage(
    repository: ref.read(conversationRepositoryProvider),
  );
});

// UI state
final conversationProvider = StateNotifierProvider<ConversationNotifier, ConversationState>((ref) {
  return ConversationNotifier(
    sendMessage: ref.read(sendMessageProvider),
  );
});
```

---

## Feature Module Pattern

Each feature (chat, voice, settings) follows the same structure:

### Domain

```
domain/
├── entities/          # Pure Dart business objects
├── repositories/      # Abstract interfaces
└── usecases/          # Single-responsibility operations
```

### Data

```
data/
├── models/            # JSON-serializable DTOs
├── datasources/       # Local/remote data access
└── repositories/      # Concrete repository implementations
```

### Presentation

```
presentation/
├── screens/           # Full-page UI components
├── widgets/           # Reusable UI components
└── providers/         # Riverpod state management
```

---

## Error Handling Strategy

### Exception Types

```dart
// exceptions.dart
class ServerException implements Exception {}
class CacheException implements Exception {}
class NetworkException implements Exception {}
class PermissionException implements Exception {}
```

### Failure Types

```dart
// failures.dart
abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(String message) : super(message);
}

class NetworkFailure extends Failure {
  NetworkFailure() : super('No internet connection');
}

class PermissionFailure extends Failure {
  PermissionFailure() : super('Permission denied');
}
```

### Error Flow

```
Data Source (throws Exception)
    ↓
Repository (catches Exception, returns Failure)
    ↓
Use Case (handles Failure)
    ↓
Provider (exposes error state)
    ↓
UI (displays error message)
```

---

## Testing Strategy

### Unit Tests
- Domain entities and use cases
- Repository implementations (with mocked data sources)
- Service implementations (with mocked APIs)

### Widget Tests
- Individual widgets (message bubble, microphone button)
- Screen layouts and interactions
- Provider state changes

### Integration Tests
- End-to-end user flows
- API integration
- Permission handling
- Audio pipeline

---

## Android-Specific Architecture

### Platform Channels

For native Android functionality:

```
Flutter (Dart)
    ↕ (MethodChannel)
Android (Kotlin)
```

**Example:** Call functionality
- `lib/features/voice/data/services/call_service.dart` (Dart side)
- `android/app/src/main/kotlin/com/andy/platform/CallChannel.kt` (Kotlin side)

### Background Service Architecture (MVP 5)

```
Flutter App
    ↓ (starts)
Android Foreground Service
    ↓ (listens)
Wake Word Detection
    ↓ (triggers)
Flutter UI (via MethodChannel)
```

---

## Security Considerations

1. **API Keys:** Stored in `flutter_secure_storage`, never hardcoded
2. **Permissions:** Progressive, just-in-time requests with clear rationale
3. **Data:** Local-first with optional cloud backup
4. **Audio:** Processed on-device or encrypted in transit
5. **Conversations:** Stored locally in encrypted Hive boxes

---

## Performance Optimizations

1. **Lazy Loading:** Providers only instantiate when accessed
2. **Caching:** Riverpod automatically caches provider results
3. **Streaming:** Real-time audio and AI responses use streams
4. **Background Isolation:** CPU-intensive tasks run in isolates
5. **Widget Rebuilds:** Riverpod selectors prevent unnecessary rebuilds

---

## Scalability Plan

### Adding New Features

1. Create new feature folder: `lib/features/new_feature/`
2. Implement domain layer (entities, repository interface, use cases)
3. Implement data layer (models, data sources, repository)
4. Implement presentation layer (screens, widgets, providers)
5. Register providers in `app.dart`

### Adding New Services

1. Define abstract interface in `domain/services/`
2. Implement concrete class in `data/services/`
3. Register as provider
4. Inject into use cases or repositories

---

## Development Workflow

### Branch Strategy
- `main`: Production-ready code
- `develop`: Integration branch
- `feature/mvp-X-feature-name`: Feature branches
- `hotfix/issue-description`: Emergency fixes

### Code Review Checklist
- [ ] Follows Clean Architecture layers
- [ ] Domain layer has no external dependencies
- [ ] Providers properly configured
- [ ] Error handling implemented
- [ ] Unit tests written
- [ ] Documentation updated

---

## Tools & IDE Setup

### Recommended VS Code Extensions
- Dart
- Flutter
- Flutter Riverpod Snippets
- Error Lens
- Better Comments

### Code Generation
```bash
# Generate JSON serialization
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes
flutter pub run build_runner watch
```

---

## Migration Path (If Needed)

### From Provider to Riverpod
Already using Riverpod from the start.

### Adding More Complex State
Use `Freezed` package for immutable state classes with unions.

### Offline-First Architecture
Implement repository pattern with local-first, sync-when-online strategy.

---

## References

- [Flutter Clean Architecture Guide](https://resocoder.com/flutter-clean-architecture-tdd/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Hive Documentation](https://docs.hivedb.dev/)
- [Android Platform Channels](https://docs.flutter.dev/development/platform-integration/platform-channels)

---

Last Updated: March 24, 2026
