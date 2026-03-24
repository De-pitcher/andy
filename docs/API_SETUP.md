# API Configuration Guide

This guide explains how to set up the required API keys for Andy.

---

## OpenAI API Setup

Andy uses OpenAI's ChatGPT API for conversational AI.

### 1. Get Your API Key

1. Go to [OpenAI Platform](https://platform.openai.com/)
2. Sign up or log in to your account
3. Navigate to [API Keys](https://platform.openai.com/api-keys)
4. Click "Create new secret key"
5. Copy the key (you won't be able to see it again!)

### 2. Configure in Andy

**Option A: Environment Variable (Recommended for Development)**

Run the app with the API key as an environment variable:

```bash
flutter run --dart-define=OPENAI_API_KEY=your_api_key_here
```

**Option B: Settings Screen (User-Provided Key)**

In MVP 2, users can enter their own API key in the Settings screen:
1. Open Andy
2. Go to Settings
3. Enter your OpenAI API key
4. Key is securely stored using `flutter_secure_storage`

### 3. Pricing

**GPT-4 Turbo Pricing (as of March 2026):**
- Input: $0.01 per 1K tokens (~750 words)
- Output: $0.03 per 1K tokens (~750 words)
- Average conversation cost: ~$0.002 - $0.01 per exchange

**Free Tier:**
- New accounts get $5 credit
- Typically good for 500-2500 exchanges
- Credit expires after 3 months

**Tips to Save Costs:**
- Use GPT-3.5 Turbo (cheaper) for MVP testing: `gpt-3.5-turbo`
- Limit conversation context window (fewer tokens sent)
- Cache common responses locally

---

## Weather API (MVP 3)

For weather queries, Andy uses OpenWeatherMap (free tier available).

### 1. Get Your API Key

1. Go to [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Navigate to [API Keys](https://home.openweathermap.org/api_keys)
4. Copy your default API key

### 2. Configure in Andy

Add to environment variables:

```bash
flutter run --dart-define=OPENAI_API_KEY=your_openai_key --dart-define=WEATHER_API_KEY=your_weather_key
```

Or add to `lib/core/config/env_config.dart`:

```dart
static const String weatherApiKey = String.fromEnvironment(
  'WEATHER_API_KEY',
  defaultValue: '',
);
```

### 3. Pricing

**Free Tier:**
- 1,000 API calls per day
- Current weather data
- 5-day forecast
- More than enough for personal use

---

## Google Custom Search API (MVP 3)

For web search functionality.

### 1. Get Your API Key

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing
3. Enable "Custom Search API"
4. Go to "Credentials" → "Create Credentials" → "API Key"
5. Copy your API key

### 2. Create Custom Search Engine

1. Go to [Programmable Search Engine](https://programmablesearchengine.google.com/)
2. Click "Add" to create new search engine
3. Set "Search the entire web" option
4. Copy your "Search Engine ID"

### 3. Configure in Andy

```bash
flutter run \
  --dart-define=OPENAI_API_KEY=your_openai_key \
  --dart-define=GOOGLE_SEARCH_API_KEY=your_search_key \
  --dart-define=GOOGLE_SEARCH_ENGINE_ID=your_engine_id
```

### 4. Pricing

**Free Tier:**
- 100 search queries per day
- $5 per 1,000 additional queries

---

## DALL-E API (MVP 3)

Image generation uses OpenAI DALL-E (same API key as ChatGPT).

### Configuration

Already configured if you have OpenAI API key set up.

### Pricing

**DALL-E 3 Pricing:**
- Standard (1024×1024): $0.040 per image
- HD (1024×1792): $0.080 per image

**DALL-E 2 Pricing (Cheaper):**
- 1024×1024: $0.020 per image
- 512×512: $0.018 per image

**Recommendation:** Use DALL-E 2 for MVP to save costs.

---

## Porcupine Wake Word (MVP 5)

For "Hey Andy" wake word detection.

### 1. Get Your Access Key

1. Go to [Picovoice Console](https://console.picovoice.ai/)
2. Sign up for a free account
3. Navigate to "Access Keys"
4. Copy your access key

### 2. Configure in Andy

```bash
flutter run \
  --dart-define=OPENAI_API_KEY=your_openai_key \
  --dart-define=PORCUPINE_ACCESS_KEY=your_porcupine_key
```

### 3. Pricing

**Free Tier:**
- Up to 3 devices
- On-device processing (no API calls)
- Perfect for personal use and testing

**Paid Plans:**
- $0.04 per device per month for commercial use
- Custom wake words available

---

## Firebase (MVP 6 - Optional)

For cloud backup, analytics, and crash reporting.

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Follow the setup wizard
4. Add an Android app with package name: `com.sparkz.andy`

### 2. Download Configuration

1. Download `google-services.json`
2. Place it in `android/app/` directory

### 3. Enable Services

In Firebase Console:
- **Firestore:** For cloud backup (optional)
- **Analytics:** For usage tracking
- **Crashlytics:** For crash reporting

### 4. Pricing

**Free Tier (Spark Plan):**
- Enough for development and small-scale apps
- 1 GB Firestore storage
- 10 GB bandwidth
- 50K read operations per day

---

## Security Best Practices

### DO:
- ✅ Use environment variables for development
- ✅ Store production keys in secure key management system
- ✅ Let users provide their own OpenAI API keys (MVP 2+)
- ✅ Use `flutter_secure_storage` for sensitive data
- ✅ Add API keys to `.gitignore`

### DON'T:
- ❌ Never commit API keys to version control
- ❌ Never hardcode keys in source code
- ❌ Don't share keys in screenshots or logs
- ❌ Don't use production keys in development

---

## Environment Variable Management

### Create `.env` file (NOT committed to git)

```bash
# .env
OPENAI_API_KEY=sk-your-key-here
WEATHER_API_KEY=your-weather-key
GOOGLE_SEARCH_API_KEY=your-search-key
GOOGLE_SEARCH_ENGINE_ID=your-engine-id
PORCUPINE_ACCESS_KEY=your-porcupine-key
```

### Add to `.gitignore`

```gitignore
# API Keys
.env
*.env
google-services.json
```

### Load with flutter_dotenv (Optional)

Add to `pubspec.yaml`:
```yaml
dependencies:
  flutter_dotenv: ^5.1.0
```

Load in `main.dart`:
```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(MyApp());
}
```

---

## Troubleshooting

### "Invalid API Key" Error

**OpenAI:**
- Verify key starts with `sk-`
- Check key hasn't expired
- Ensure billing is set up in OpenAI account

**Weather API:**
- Wait 10-15 minutes after creating key (activation delay)
- Verify key in dashboard

### "Rate Limit Exceeded"

**OpenAI:**
- Free tier: 3 requests per minute
- Paid tier: 60 requests per minute
- Implement exponential backoff retry logic

**Google Search:**
- Free tier: 100 queries per day
- Use caching to reduce queries

### API Cost Control

**Set up billing alerts:**
1. OpenAI: Set usage limits in account settings
2. Google Cloud: Create budget alerts
3. Monitor usage regularly during development

**Cost-saving tips:**
- Use GPT-3.5 instead of GPT-4 for testing
- Cache common responses
- Limit conversation context window
- Implement local command handling (no API calls)

---

## Quick Start (MVP 1)

Minimum required for MVP 1:

```bash
flutter run --dart-define=OPENAI_API_KEY=your_openai_key
```

That's it! You can add other APIs as you progress through MVPs.

---

Last Updated: March 24, 2026
