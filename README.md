# News App

A Flutter news application that fetches and displays top headlines from NewsAPI with infinite scrolling, detailed article views, and robust error handling.

## How to Run

### Prerequisites
- **Flutter SDK**: 3.32.8 or higher
- **Dart SDK**: 3.8.1 or higher
- **NewsAPI Key**: Get your free API key from [newsapi.org](https://newsapi.org)

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd news_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Key**
   - Create a `.env` file in the root directory
   - Add your NewsAPI key:
     ```
     NEWS_API_KEY=your_api_key_here
     NEWS_API_BASE_URL=newsapi.org
     ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Commands
- **Analyze code**: `flutter analyze`
- **Format code**: `dart format .`
- **Run tests**: `flutter test`

## Architecture Overview

### Design Pattern: MVVM (Model-View-ViewModel)
The app follows a clean architecture with clear separation of concerns:

```
├── models/          # Data models (Article, NewsResponse)
├── services/        # API communication layer
├── repositories/    # Business logic & data management
├── viewmodels/      # State management & UI logic
├── views/           # UI screens
├── widgets/         # Reusable UI components
└── utils/           # Helper utilities
```

### Key Components

**Service Layer (`ApiClient`)**
- Raw HTTP API communication
- JSON parsing and response handling
- Timeout management

**Repository Layer (`NewsRepository`)**
- Business logic implementation
- Retry mechanism (3 attempts with exponential backoff)
- Error handling and transformation
- Data caching and pagination

**ViewModel Layer (`NewsViewModel`)**
- State management using `ChangeNotifier`
- UI state coordination (loading, loaded, error, empty)
- Pagination logic and infinite scrolling
- User-friendly error message formatting

**View Layer**
- Reactive UI using `ListenableBuilder`
- Pull-to-refresh functionality
- Infinite scroll with loading indicators
- Navigation state preservation

### Key Packages

| Package | Purpose |
|---------|---------|
| `http: ^1.5.0` | HTTP requests to NewsAPI |
| `flutter_dotenv: ^6.0.0` | Environment variable management |
| `url_launcher: ^6.3.2` | Opening article URLs in browser |
| `provider: ^6.1.5+1` | State management (future enhancement) |
| `intl: ^0.19.0` | Date formatting utilities |

## Features

### Core Functionality
- ✅ **News Feed**: Display top headlines with images and metadata
- ✅ **Article Details**: Full article view with "Read More" functionality
- ✅ **Infinite Scrolling**: Automatic pagination on scroll
- ✅ **Pull-to-Refresh**: Manual refresh capability
- ✅ **Related Articles**: Random article suggestions

### State Management
- ✅ **Loading States**: Skeleton loading and pagination indicators
- ✅ **Error Handling**: Network errors, API failures, rate limiting
- ✅ **Empty States**: No articles available messaging
- ✅ **Retry Logic**: Automatic retries with user-initiated fallback

### User Experience
- ✅ **Navigation Preservation**: List state maintained during navigation
- ✅ **Responsive Design**: Adaptive layouts and proper image handling
- ✅ **Error Recovery**: User-friendly error messages with retry options
- ✅ **Offline Handling**: Network connectivity error management

## Assumptions & Trade-offs

### Assumptions
1. **API Reliability**: NewsAPI provides consistent response format
2. **Network Connectivity**: Users have internet access for initial load
3. **Image Availability**: Article images may not always be available
4. **Content Language**: Defaulting to US English content

### Trade-offs

**Performance vs Simplicity**
- ✅ **Chosen**: In-memory caching for simplicity
- ❌ **Alternative**: Persistent local database (Hive/SharedPreferences)
- **Rationale**: Faster development, sufficient for demo purposes

**Image Handling**
- ✅ **Chosen**: Network images with error fallbacks
- ❌ **Alternative**: Image caching with `cached_network_image`
- **Rationale**: Reduced complexity, acceptable for demo

**Error Handling Strategy**
- ✅ **Chosen**: Repository-level retry with user-friendly messages
- ❌ **Alternative**: Service-level retries with technical error details
- **Rationale**: Better user experience, follows Flutter architecture guidelines

### Known Limitations
- No offline reading capability
- No article search or filtering functionality
- No user preferences or customization options