# Test Interview Project

A Flutter project using clean architecture with the following key packages and features.

## Project Architecture and Dependencies

### Core Dependencies
- **flutter_bloc (^9.1.1)**: State management solution
- **get_it (^9.0.5)**: Dependency injection service locator
- **injectable (^2.6.0)**: Code generation for dependency injection
- **dio (^5.9.0)**: HTTP client for API calls
- **dartz (^0.10.1)**: Functional programming features
- **freezed_annotation (^3.1.0)**: Annotations for code generation
- **json_annotation (^4.9.0)**: Annotations for JSON serialization

### Development Dependencies
- **build_runner (^2.10.1)**: Code generation tool
- **freezed (^3.2.3)**: Code generation for immutable classes
- **json_serializable (^6.11.1)**: JSON serialization/deserialization
- **injectable_generator (^2.9.1)**: Dependency injection code generation
- **flutter_lints (^5.0.0)**: Recommended lints for Flutter

## Project Structure

```
lib/
  ├── application/     # Application logic (BLoCs, Cubits)
  ├── core/           # Core functionality and utilities
  ├── domain/         # Business logic and entities
  ├── infrastructure/ # External implementations (APIs, repositories)
  └── presentation/   # UI layer (widgets, screens)
```

## Setup and Installation

1. Ensure you have Flutter installed and setup
2. Clone this repository
3. Run `flutter pub get` to install dependencies
4. Run `flutter pub run build_runner build --delete-conflicting-outputs` to generate necessary code
5. Run the app using `flutter run`

## Code Generation

This project uses several code generation tools:
- For freezed classes: `flutter pub run build_runner build`
- For JSON serialization: `flutter pub run build_runner build`
- For dependency injection: `flutter pub run build_runner build`

You can run all code generation with:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Architecture Overview

This project follows Clean Architecture principles:
- **Domain Layer**: Contains business logic and entities
- **Application Layer**: Contains BLoCs for state management

## Login Workflow

The login flow is implemented using BLoC, repository, and clean architecture principles:

### 1. UI Layer (`LoginView`)
- The user enters their email and password in the login form.
- On submit, the UI dispatches a `LoginEvent.login` event to the `LoginBloc`.
- The UI listens for state changes using `BlocListener`:
   - Shows a loading dialog during authentication.
   - Navigates to the home screen on success.
   - Displays an error message on failure.

### 2. Application Layer (`LoginBloc`)
- Receives the login event and emits a loading state.
- Calls the `LoginService.login` method with the provided credentials.
- Handles the result:
   - On success, saves the token using `SharedPref` and emits a success state with the response.
   - On failure, emits an error state.

### 3. Domain & Infrastructure Layer (`LoginRepository`)
- Implements `LoginService`.
- Makes an HTTP POST request to the login API using Dio.
- Parses the response into a `LoginResponse` model.
- Returns either a success (`Right`) or failure (`Left`) using the `dartz` package.

### 4. Models
- `LoginResponse` contains the token, message, and user info.
- `User` model holds user details (id, fullName, email).

### Summary
- The login flow is fully reactive and uses dependency injection, state management, and error handling best practices.
- All business logic is separated from the UI, following clean architecture.
- **Infrastructure Layer**: Contains external implementations
- **Presentation Layer**: Contains UI components

## State Management

The project uses flutter_bloc for state management:
- BLoCs handle business logic and state changes
- Events represent user actions
- States represent UI states

## API Integration

API integration is handled using:
- Dio for HTTP requests
- JSON serialization for data parsing
- Repository pattern for data management

## Splash Screen Implementation

The project implements a splash screen using BLoC pattern with the following structure:

### Directory Structure
```
lib/
  ├── application/
  │   └── bloc/
  │       ├── splash_bloc.dart       # Main BLoC logic
  │       ├── splash_bloc.freezed.dart # Generated code
  │       ├── splash_event.dart      # Events for splash actions
  │       └── splash_state.dart      # States for splash screen
  ├── core/
  │   ├── di/
  │   │   ├── injectable.config.dart # Generated DI configuration
  │   │   └── injectable.dart        # DI setup
  │   └── helpers/
  │       └── screen_helper.dart     # Screen utilities
  └── presentation/
      └── splash/
          └── splash_view.dart       # Splash screen UI
```

### Components Explanation

1. **Splash BLoC (`application/bloc/splash_bloc.dart`)**
   - Manages splash screen logic and navigation
   - Handles initialization tasks
   - Uses freezed for immutable state management
   - Transitions to login screen after initialization

2. **Splash Events (`application/bloc/splash_event.dart`)**
   - Defines possible splash screen events
   - Typically includes:
     - Initialization event
     - Navigation events
     - Error handling events

3. **Splash States (`application/bloc/splash_state.dart`)**
   - Represents different states of splash screen:
     - Initial loading
     - Initialization complete
     - Error states

4. **Splash View (`presentation/splash/splash_view.dart`)**
   - UI implementation of splash screen
   - Listens to BLoC states
   - Shows loading indicators
   - Handles transitions

5. **Dependencies**
   - Uses `injectable` for dependency injection
   - Utilizes `freezed` for immutable state classes
   - Implements `flutter_bloc` for state management

### Flow
1. Application starts at splash screen
2. SplashBloc initializes necessary components
3. Screen shows loading state
4. After initialization:
   - Success: Navigates to Login (`presentation/login/login_view.dart`)
   - Failure: Shows error state

### Screen Helper
The `core/helpers/screen_helper.dart` provides utilities for:
- Screen size calculations
- Responsive design helpers
- Navigation methods

### Dependency Injection
- Configuration in `core/di/injectable.dart`
- Generated setup in `injectable.config.dart`
- Manages SplashBloc and dependencies

## Getting Started

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
