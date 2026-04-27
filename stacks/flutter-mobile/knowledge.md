# Flutter Mobile Knowledge

Use this pack when the project has a Flutter client or is primarily a Flutter
mobile application.

## Executable Contract

This pack guarantees:

- manifest-level stack context for Flutter repos
- a CI fragment and quality-gate commands for format, analyze, and test
- starter notes that point to the required app-shell bootstrap step

This pack does not provide:

- generated platform folders or a ready-to-run Flutter app shell
- signing, release, or store-distribution configuration

## Core Conventions

- Follow Effective Dart and the active lint rules in `analysis_options.yaml`.
- Use `package:` imports inside `lib/` when the repo enforces them.
- Prefer `const`, `final`, strong typing, and null-safe code.
- Use single quotes and trailing commas where Dart formatting expects them.

## Bug-Prevention Rules

- Never use `BuildContext` after an `await` without checking `mounted` first.
- Dispose `TextEditingController`, `AnimationController`, `FocusNode`,
  `ScrollController`, `StreamSubscription`, and `Timer` instances.
- Every `listen()` call should have a corresponding `cancel()`.
- Every `StreamController` should be closed.
- Every newly used asset should be registered in `pubspec.yaml`.
- If a feature needs platform permissions, update both iOS and Android config.
- Do not use `print()` in production code.

## Design And Architecture Notes

- Keep state local unless there is a clear reason to lift it.
- Avoid unnecessary global state patterns early.
- Respect platform-specific behavior such as permissions, lifecycle, and keyboard
  interactions.
- Think about offline behavior explicitly when the feature touches networking.

## Testing Focus

- model tests
- widget tests
- service or integration tests for side effects and networking
- platform-permission and asset-registration behavior when native capabilities
  are introduced
