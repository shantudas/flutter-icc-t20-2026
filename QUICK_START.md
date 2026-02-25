# 🚀 Quick Start Guide

## Clean Architecture Implementation - ICC T20 Men's 2026

This guide will help you understand and run the clean architecture implementation.

## ✅ Prerequisites

- Flutter SDK 3.8.1 or higher
- Dart SDK
- An IDE (VS Code or Android Studio)

## 📦 Installation

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Generate Dependency Injection Code
```bash
dart run build_runner build --delete-conflicting-outputs
```

This generates the `injection_container.config.dart` file required for dependency injection.

### 3. Run the Application
```bash
flutter run
```

## 🏗️ Architecture Overview

The project follows **Clean Architecture** with 3 main layers:

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (UI, BLoC, Screens, Widgets)          │
│                                         │
│  ↓ Depends on ↓                        │
├─────────────────────────────────────────┤
│          Domain Layer                   │
│  (Entities, Use Cases, Repository       │
│   Interfaces - Pure Dart)               │
│                                         │
│  ↑ Implemented by ↑                    │
├─────────────────────────────────────────┤
│           Data Layer                    │
│  (Models, Data Sources, Repository      │
│   Implementations)                      │
└─────────────────────────────────────────┘
```

## 📱 Features

### Schedule Tab
- View matches by date
- Live matches with real-time updates
- Pre-match and completed match views
- Powered by **ScheduleBloc**

### My Games Tab
- Select favorite teams
- View team-specific matches
- Powered by **MyGamesBloc**

### Statistics Tab
- View standings
- Top players rankings
- Powered by **StatisticsBloc**

## 🔧 Key Components

### Domain Layer (Business Logic)
```dart
// Entities - Core business objects
features/tournament/domain/entities/
├── match.dart      // Match entity
├── team.dart       // Team entity
└── player.dart     // Player entity

// Use Cases - Single responsibility actions
features/tournament/domain/usecases/
├── get_matches_by_date.dart
├── get_favorite_teams.dart
└── get_top_players.dart
```

### Data Layer (Data Management)
```dart
// Data Sources - Where data comes from
features/tournament/data/datasources/
├── match_local_data_source.dart   // Mock match data
├── team_local_data_source.dart    // Mock team data
└── player_local_data_source.dart  // Mock player data

// Repository Implementations
features/tournament/data/repositories/
├── match_repository_impl.dart
├── team_repository_impl.dart
└── player_repository_impl.dart
```

### Presentation Layer (UI)
```dart
// BLoC - State management
features/tournament/presentation/bloc/
├── schedule/
│   ├── schedule_bloc.dart
│   ├── schedule_event.dart
│   └── schedule_state.dart
├── my_games/
└── statistics/

// Screens
screens/
├── home_screen_new.dart      // Main screen
├── schedule_tab_new.dart     // Schedule view
├── my_games_tab_new.dart     // My games view
└── statistics_tab_new.dart   // Statistics view
```

## 🎯 How It Works

### Example: Loading Matches for a Date

1. **User Action**: User selects a date in the UI
   ```dart
   // schedule_tab_new.dart
   context.read<ScheduleBloc>().add(LoadMatchesByDate(date));
   ```

2. **BLoC Processes Event**: ScheduleBloc receives the event
   ```dart
   // schedule_bloc.dart
   final result = await getMatchesByDate(
     GetMatchesByDateParams(date: event.date),
   );
   ```

3. **Use Case Executes**: GetMatchesByDate calls the repository
   ```dart
   // get_matches_by_date.dart
   return await repository.getMatchesByDate(params.date);
   ```

4. **Repository Fetches Data**: Calls data source
   ```dart
   // match_repository_impl.dart
   final matches = await localDataSource.getMatchesByDate(date);
   return Right(matches);
   ```

5. **Data Source Returns Mock Data**
   ```dart
   // match_local_data_source.dart
   return _allMatches.where((m) => m.matchDate == date).toList();
   ```

6. **BLoC Emits New State**: UI rebuilds
   ```dart
   emit(ScheduleLoaded(
     liveMatches: [...],
     upcomingMatches: [...],
     completedMatches: [...],
   ));
   ```

## 🧪 Testing

### Run Unit Tests
```bash
flutter test
```

### Run Widget Tests
```bash
flutter test --coverage
```

### Test Individual BLoC
```dart
import 'package:bloc_test/bloc_test.dart';

blocTest<ScheduleBloc, ScheduleState>(
  'emits ScheduleLoaded when date is loaded successfully',
  build: () => ScheduleBloc(getMatchesByDate: mockUseCase),
  act: (bloc) => bloc.add(LoadMatchesByDate(DateTime.now())),
  expect: () => [
    ScheduleLoading(),
    ScheduleLoaded(liveMatches: [], upcomingMatches: [], completedMatches: []),
  ],
);
```

## 🔄 Switching Between Old and New Implementation

In `main.dart`, you can switch between implementations:

```dart
// Clean Architecture (NEW)
home: const HomeScreenNew(),

// Original Implementation (OLD)
home: const HomeScreen(),
```

Both versions have **identical UI** but different internal architecture.

## 📂 Project Structure Quick Reference

```
lib/
├── core/                    # Shared utilities
│   ├── constants/
│   ├── di/                 # Dependency Injection
│   ├── error/              # Error handling
│   └── usecases/
│
├── features/tournament/     # Main feature
│   ├── data/               # Data layer
│   ├── domain/             # Business logic (Pure Dart)
│   └── presentation/       # UI layer (BLoC)
│
├── screens/                # UI screens
├── widgets/                # Reusable widgets
└── main.dart               # Entry point
```

## 💡 Tips

### Adding a New Feature

1. **Create Entity** in `domain/entities/`
2. **Create Repository Interface** in `domain/repositories/`
3. **Create Use Case** in `domain/usecases/`
4. **Create Model** in `data/models/`
5. **Create Data Source** in `data/datasources/`
6. **Implement Repository** in `data/repositories/`
7. **Create BLoC** in `presentation/bloc/`
8. **Build UI** in `screens/`

### Adding Real API Integration

Replace mock data sources with real API calls:

```dart
// Instead of mock data source
class MatchRemoteDataSource implements MatchLocalDataSource {
  final http.Client client;
  
  @override
  Future<List<MatchModel>> getMatchesByDate(DateTime date) async {
    final response = await client.get(Uri.parse('$baseUrl/matches?date=$date'));
    return (json.decode(response.body) as List)
        .map((json) => MatchModel.fromJson(json))
        .toList();
  }
}
```

## 📚 Learn More

- **ARCHITECTURE.md** - Detailed architecture documentation
- **IMPLEMENTATION_SUMMARY.md** - What was implemented
- [Flutter BLoC Documentation](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## ❓ Common Questions

### Q: Why use Clean Architecture?
A: Separation of concerns, testability, maintainability, and scalability.

### Q: Can I modify the UI?
A: Yes! The UI is completely independent of business logic.

### Q: How do I add persistence?
A: Create a new data source that uses Hive/SQLite and update the repository.

### Q: What if I want to add more tabs?
A: Follow the same pattern: Entity → Repository → Use Case → BLoC → Screen

## 🎉 You're Ready!

The project is fully set up and ready to run. Explore the code, modify it, and build amazing features!

```bash
flutter run
```

Happy coding! 🚀
