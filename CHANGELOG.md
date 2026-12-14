# Changelog

## 1.1.0 - 2026-12-15

### Changed

- Updated Flutter package dependencies and resolved Riverpod and Fluttertoast compatibility changes.
- Replaced deprecated colour-opacity APIs and cleaned up analyzer warnings.
- Updated the Android toolchain (Gradle 8.14, Android Gradle Plugin 8.11, Kotlin 2.2, Java 17).
- Added CocoaPods configuration for Apple platforms.
- Expanded the setup, testing, design-credit, and licensing documentation.
- Raised the minimum Dart SDK to 3.10 (Flutter 3.38), iOS to 13.0 and macOS to 10.15.
- Switched the web entry point to `flutter_bootstrap.js`.

### Added

- Widget tests covering the welcome screen, navigation home, and search on the "View all" screen.
- GitHub Actions checks for formatting, analysis, tests, the release web build, and a debug Android build.
- An MIT licence.

### Fixed

- The "Recommended" heading no longer overflows on narrow phone screens.
- Search on the "View all" screen is no longer case-sensitive.
- The splash screen no longer navigates after it has been closed.
