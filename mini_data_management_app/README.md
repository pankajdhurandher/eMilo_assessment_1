# Mini Data Management App

An offline Flutter mobile application demonstrating local data persistence, authentication, and simple state management without any backend.

## Features

1.  **Splash Screen**: Checks app state (Onboarding seen? Logged in?) and routes accordingly.
2.  **Onboarding**: One-time welcome screen.
3.  **Local Authentication**:
    *   Signup (Stores credentials locally).
    *   Login (Validates against stored credentials).
    *   Logout (Resets login state).
4.  **Data Management**:
    *   Add Addresses (City + Street).
    *   Persist data across app restarts using `shared_preferences`.
    *   List saved addresses.

## Tech Stack

*   **Flutter & Dart**
*   **SharedPreferences**: For local storage (flags and JSON data).
*   **Material UI**: Clean and simple interface.

## Folder Structure

```
lib/
├── main.dart                 // Entry point
├── models/
│   ├── user_model.dart       // User placeholder
│   └── address_model.dart    // Address placeholder
├── services/
│   ├── storage_service.dart  // SharedPreferences wrapper
│   └── auth_service.dart     // Login/Signup logic
└── screens/
    ├── splash_screen.dart    // Initial routing
    ├── onboarding_screen.dart// First-run experience
    ├── login_screen.dart     // Authentication
    ├── signup_screen.dart    // Registration
    └── home_screen.dart      // Address list & input
```

## How to Run

1.  **Prerequisites**: Flutter SDK installed.
2.  **Get Dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run App**:
    ```bash
    flutter run
    ```

## Logic Overview

*   **Flags**: `hasSeenOnboarding` and `isLoggedIn` boolean flags control the initial navigation flow in `SplashScreen`.
*   **Data Storage**:
    *   Users are stored as a JSON map string in `users_db`.
    *   Addresses are stored as a JSON list string in `addresses` (or `addresses_userEmail`).

## Notes

*   This app uses **local storage only**. Deleting the app/data clears all registered users and addresses.
*   No internet connection is required.