# Flutter Mobile Quality Gates

Run these before claiming a Flutter change is done:

```bash
dart format --set-exit-if-changed .
flutter analyze
flutter test
```

These commands are executable only after the repo contains a real Flutter app
shell created with `flutter create` or copied from a known-good baseline.

If you touch release or build-sensitive Android plumbing, also verify:

```bash
flutter build apk --debug
```
