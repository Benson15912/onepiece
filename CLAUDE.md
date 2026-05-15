# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Multi-platform Flutter app (Android, iOS, macOS, Windows, Linux, Web). Currently a minimal scaffold — `lib/main.dart` is the only Dart source file. Application ID: `com.example.onepiece`.

- Dart SDK: `^3.11.5`
- Flutter: `>=3.18.0-18.0.pre.54`

## Commands

```sh
flutter pub get          # Install dependencies
flutter run              # Run on connected device/emulator
flutter run -d chrome    # Run in browser
flutter analyze          # Lint (uses flutter_lints)
flutter format lib/      # Auto-format Dart code
flutter test             # Run tests
flutter build apk        # Build Android APK
flutter build windows    # Build Windows executable
flutter build web        # Build web version
flutter clean            # Clear build artifacts
```

## Product Requirements

See `ApplicationFeatures.md` for the full feature spec — card properties, collection tracking, and deck building rules.
See `ApiList.md` for list of apis available.
See `design.md` for visual design direction — color palette, typography, component patterns, and layout principles.

## Architecture

All app logic lives under `lib/`. Entry point is `lib/main.dart`. Platform-native code (Kotlin for Android, Swift for iOS/macOS, C++ via CMake for Windows/Linux) is in their respective top-level directories and only needs modification when adding platform channels or native plugins.

Linting rules are in `analysis_options.yaml` (inherits `package:flutter_lints/flutter.yaml`).
