# ICC T20 Men's 2026

![Flutter](https://img.shields.io/badge/Flutter-3.32.5-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.8.1-0175C2?logo=dart)
![BLoC](https://img.shields.io/badge/State%20Management-BLoC-blueviolet)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)
![License](https://img.shields.io/badge/License-MIT-green)

> A comprehensive Flutter application for tracking the ICC T20 Men's World Cup 2026, featuring real-time match schedules, team standings, player statistics, and personalized match tracking with Clean Architecture and BLoC pattern.

---

## Table of Contents

- [Technical Stack](#technical-stack)
- [Architecture & Project Structure](#architecture--project-structure)
- [Generative AI Usage](#generative-ai-usage)
- [How to Run](#how-to-run)
- [Screenshots](#screenshots)
- [License](#license)

---

## Technical Stack

| Layer | Technology | Purpose |
|---|---|---|
| UI Framework | [Flutter](https://flutter.dev) 3.32.5 | Cross-platform UI rendering |
| Language | Dart 3.8.1 | Primary programming language |
| State Management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) 8.1.3 | BLoC pattern implementation |
| Dependency Injection | [get_it](https://pub.dev/packages/get_it) 7.6.4 | Service locator pattern |
| Code Generation | [injectable](https://pub.dev/packages/injectable) 2.3.2 | Automated dependency injection |
| Functional Programming | [dartz](https://pub.dev/packages/dartz) 0.10.1 | Either type for error handling |
| Utilities | [equatable](https://pub.dev/packages/equatable) 2.0.5 | Value equality for entities and models |
| Internationalization | [intl](https://pub.dev/packages/intl) 0.19.0 | Date/time formatting |
| Testing | [bloc_test](https://pub.dev/packages/bloc_test) 9.1.5 | BLoC testing utilities |
| Mocking | [mocktail](https://pub.dev/packages/mocktail) 1.0.1 | Test mock generation |

> For the full dependency list refer to [`pubspec.yaml`](./pubspec.yaml).

---

## Architecture & Project Structure

### Architectural Approach

This project follows **Clean Architecture** principles with strict layer separation across **Presentation**, **Domain**, and **Data** layers. Each layer maintains clear boundaries and dependencies flow inward, ensuring the core business logic (Domain layer) remains framework-agnostic and fully testable.

**State management** is handled exclusively through the **BLoC (Business Logic Component) pattern**. UI components are stateless and reactive—they dispatch `Events` to BLoCs and rebuild in response to emitted `States`. This unidirectional data flow eliminates imperative state mutations and keeps the UI declarative.

**Dependency injection** is managed through GetIt with Injectable code generation, providing type-safe service location and automatic registration of dependencies. This enables easy testing and decoupling of components.

**Feature-based modularization** organizes the codebase into three main features: Teams, Schedule, and Statistics. Each feature contains its own complete Clean Architecture layer structure, promoting scalability and maintainability.

**Error handling** uses Dartz's `Either` type to handle failures gracefully throughout the application, providing type-safe error propagation from data sources to the presentation layer.

### Project Structure

```
lib/
├── core/                        # App-wide utilities, constants, DI, theme
│   ├── constants/
│   │   └── ui_constants.dart           # UI dimensions, animations, spacings
│   ├── error/
│   │   ├── failures.dart               # Abstract failure types
│   │   └── exceptions.dart             # Custom exception classes
│   ├── usecases/
│   │   └── usecase.dart                # Base UseCase abstract class
│   ├── di/
│   │   ├── injection_container.dart    # GetIt DI configuration
│   │   └── injection_container.config.dart  # Generated DI code
│   └── theme/
│       ├── app_theme.dart              # Material theme configuration
│       └── app_colors.dart             # Color palette
├── config/                      # Configuration files
│   └── theme/
│       └── app_theme.dart              # Theme definitions
├── features/                    # Feature modules (Clean Architecture)
│   ├── teams/                   # Teams feature module
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── team_model.dart
│   │   │   ├── datasources/
│   │   │   │   └── team_local_data_source.dart
│   │   │   └── repositories/
│   │   │       └── team_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── team.dart                   # Team entity
│   │   │   ├── repositories/
│   │   │   │   └── team_repository.dart        # Abstract interface
│   │   │   └── usecases/
│   │   │       ├── get_all_teams.dart
│   │   │       ├── get_favorite_teams.dart
│   │   │       └── get_matches_by_teams.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   └── my_games/
│   │       │       ├── my_games_bloc.dart
│   │       │       ├── my_games_event.dart
│   │       │       └── my_games_state.dart
│   │       ├── pages/
│   │       │   └── my_games_tab.dart
│   │       └── widgets/
│   ├── schedule/                # Schedule feature module
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── match_model.dart
│   │   │   ├── datasources/
│   │   │   │   └── match_local_data_source.dart
│   │   │   └── repositories/
│   │   │       └── match_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── match.dart                  # Match entity
│   │   │   ├── repositories/
│   │   │   │   └── match_repository.dart       # Abstract interface
│   │   │   └── usecases/
│   │   │       └── get_matches_by_date.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   └── schedule/
│   │       │       ├── schedule_bloc.dart
│   │       │       ├── schedule_event.dart
│   │       │       └── schedule_state.dart
│   │       ├── pages/
│   │       │   └── schedule_tab.dart
│   │       └── widgets/
│   └── statistics/              # Statistics feature module
│       ├── data/
│       │   ├── models/
│       │   │   └── player_model.dart
│       │   ├── datasources/
│       │   │   └── player_local_data_source.dart
│       │   └── repositories/
│       │       └── player_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── player.dart                 # Player entity
│       │   ├── repositories/
│       │   │   └── player_repository.dart      # Abstract interface
│       │   └── usecases/
│       │       └── get_top_players.dart
│       └── presentation/
│           ├── bloc/
│           │   └── statistics/
│           │       ├── statistics_bloc.dart
│           │       ├── statistics_event.dart
│           │       └── statistics_state.dart
│           ├── pages/
│           │   └── statistics_tab.dart
│           └── widgets/
├── screens/
│   └── home_screen.dart         # Main screen with tab navigation
├── main.dart                    # App entry point with DI initialization
└── app.dart                     # Root app widget (if exists)
```

### BLoC Classes

| BLoC | Responsibility |
|---|---|
| `MyGamesBloc` | Manages user's favorite teams, personalized match tracking, and team-specific match schedules |
| `ScheduleBloc` | Handles match schedule retrieval by date, filtering, and real-time match status updates |
| `StatisticsBloc` | Manages player rankings, statistics retrieval, and performance data across categories |

### Key Use Cases

**Teams Feature:**
- `GetAllTeams` - Retrieves all participating teams with standings data
- `GetFavoriteTeams` - Fetches user's selected favorite teams
- `GetMatchesByTeams` - Retrieves matches filtered by specific teams

**Schedule Feature:**
- `GetMatchesByDate` - Fetches matches for a specific date range

**Statistics Feature:**
- `GetTopPlayers` - Retrieves top-ranked players by category (batting, bowling, all-rounder)

### Domain Entities

**Team:**
- Properties: id, name, flagPath, position, points, played, won, lost
- Represents tournament teams with standings information

**Match:**
- Properties: id, tournament, team1/team2 data (name, flag, score), matchDate, matchTime, status (live/upcoming/completed), notifications, favorites, liveStatus, winnerText
- Represents match fixtures and results

**Player:**
- Properties: id, rank, name, country, points, category, imagePath
- Represents player statistics and rankings

---

## Generative AI Usage

AI-assisted development (GitHub Copilot with Claude Sonnet 4.5) was used extensively throughout this project to accelerate implementation while maintaining architectural integrity. Every AI-generated output was reviewed, refactored to match Clean Architecture principles, and tested before integration.

### How It Was Used

| Area | Prompt Used | How Output Was Adapted |
|---|---|---|
| **BLoC Boilerplate** | "Generate Flutter BLoC classes for managing ICC T20 match schedules with events for loading matches by date, filtering by status (live/upcoming/completed), marking favorites, and enabling notifications. States should cover loading, loaded with match list, error, and empty states. Include proper Equatable implementation and stream transformers for debouncing search queries." | Refactored state classes to use Equatable for value comparison. Split complex loading logic into separate event handlers. Added proper error handling with custom Failure types from domain layer. Integrated use cases instead of direct repository calls. Implemented proper stream subscription management and disposal. |
| **Clean Architecture Layers** | "Create a complete Clean Architecture implementation for a sports statistics feature in Flutter with domain entities (Player with rank, name, country, points, category, imagePath), repository interfaces, use cases (GetTopPlayers with category filter), data models, local data sources, and repository implementations. Use Dartz Either for error handling and create custom Failure types for network, cache, and server errors." | Reorganized folder structure to match feature-based separation with teams/schedule/statistics modules. Renamed files to follow snake_case convention consistently. Added @injectable annotations for GetIt dependency injection with proper scope management. Created separate exceptions and failures for better error granularity. Implemented proper entity-to-model mapping in repositories with null safety. |
| **Injectable DI Setup** | "Generate GetIt with Injectable setup for Flutter app with Clean Architecture. Use @module for third-party dependencies, @singleton for repositories and data sources, @lazySingleton for use cases, and @injectable for BLoCs. Include proper initialization function with async Hive setup. Register BLoCs as factory instances, repositories as singletons, and create modules for external dependencies." | Modified to use @InjectableInit annotation with proper configuration. Created separate modules for external dependencies. Added environment-specific configurations for dev/prod. Ensured proper disposal of BLoCs through factory registration. Added pre-resolve for async dependencies. Created extension methods for cleaner initialization. |
| **Match Entity Design** | "Create a Match entity for ICC T20 cricket app with properties for tournament name, two teams (with names, flags, scores), match date/time, status (live/upcoming/completed), live status indicators, winner text, notification and favorite flags. Use Equatable for value equality. Add copyWith method for immutability. Include proper null safety for optional fields like scores and winner text." | Separated domain entity from data model. Added validation logic for match status transitions. Created value objects for complex properties like TeamInfo and MatchResult. Implemented business logic methods (isLive, isUpcoming, canNotify) within entity. Added factory constructors for different match states. Enhanced copyWith to handle nested object updates. |
| **UI State Handling** | "Create a schedule screen in Flutter using BlocBuilder and BlocListener to display ICC T20 matches. Show loading shimmer effects, empty state with illustration when no matches, error state with retry button, and success state with grouped matches by date. Include pull-to-refresh, infinite scroll pagination, filter chips for live/upcoming/completed, and smooth animations. Use Material 3 design with custom color scheme." | Restructured to use multiple BlocBuilders for different BLoCs instead of single nested builder. Extracted complex widgets (MatchCard, FilterChips, DateGroupHeader, LoadingShimmer) into dedicated reusable components. Added BlocListener for showing snackbars on errors. Implemented custom scroll physics for better UX. Added hero animations for navigation transitions. Used SliverAppBar with custom flexible space for immersive header. |
| **Data Source Implementation** | "Create a local data source for teams using static data with all 20 ICC T20 World Cup 2026 participating teams. Include team names (Australia, India, Pakistan, England, South Africa, New Zealand, Bangladesh, Sri Lanka, Afghanistan, West Indies, Ireland, Zimbabwe, Netherlands, Scotland, UAE, Namibia, Oman, USA, Canada, Nepal), flag asset paths, and standings data (position, points, played, won, lost). Return as Either<Failure, List<TeamModel>>." | Migrated from static data to JSON asset loading for scalability. Added proper asset bundle reading with error handling. Implemented caching mechanism to avoid repeated file reads. Created data validation logic to ensure data integrity. Added mock data generator for testing. Separated test fixtures from production data. Implemented proper exception to failure mapping. |

## How to Run

### Prerequisites

Ensure the following are installed and configured on your machine before proceeding.

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.8.1 or above)
- Dart SDK (bundled with Flutter)
- Android Studio or Xcode (for running on a simulator or physical device)
- A connected device or running emulator

Verify your Flutter environment is ready by running:

```bash
flutter doctor
```

All checkmarks should be green before continuing.

### Setup & Run

**1. Clone the repository**

```bash
git clone https://github.com/yourusername/icc_t20_mens_2026.git
cd icc_t20_mens_2026
```

**2. Install dependencies**

```bash
flutter pub get
```

**3. Generate Injectable code** (if not already generated)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

**4. Run the app**

```bash
# Run on a connected device or emulator
flutter run

# Run on a specific device
flutter run -d <device-id>

# Run in release mode
flutter run --release
```

**5. Run tests** (optional but recommended)

```bash
flutter test
```

### Platform-Specific Configuration

**Android:**
- Minimum SDK: 21 (Android 5.0 Lollipop)
- Target SDK: 34 (Android 14)

**iOS:**
- Minimum iOS version: 12.0
- Requires Xcode 14.0 or higher

---

## Screenshots

<div align="center">
  <img src="./screenshots/icc_t20.gif" alt="ICC T20 App Demo" width="300"/>
</div>

<div align="center">
  <img src="./screenshots/Screenshot_20260225_205258.png" width="250"/>
  <img src="./screenshots/Screenshot_20260225_205314.png" width="250"/>
  <img src="./screenshots/Screenshot_20260225_205325.png" width="250"/>
</div>

<div align="center">
  <img src="./screenshots/Screenshot_20260225_205334.png" width="250"/>
  <img src="./screenshots/Screenshot_20260225_205358.png" width="250"/>
  <img src="./screenshots/Screenshot_20260225_205413.png" width="250"/>
</div>

---

## License

This project is licensed under the [MIT License](./LICENSE).