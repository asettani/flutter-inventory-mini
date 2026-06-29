# Flutter Tech Test (Flutter + Dart)

You have a small inventory app.

It uses:

- Flutter
- Dart
- `flutter_test` for unit / widget tests

## Goal

Fix the application so the behavior matches the acceptance criteria below, and add **one** unit test.

Timebox: **~10 minutes**.

## Requirements

### 1) Low‑stock filter

There is a **"Low stock only"** toggle.

- When enabled, the list must show only products with `stock <= 3`.
- When disabled, the list must show all products.

### 2) Stock buttons

The **+** and **–** buttons must update the stock:

- **+** increments by 1 (no upper bound).
- **–** decrements by 1 but **must not go below 0**.

### 3) Summary bar

The summary must show `Showing X / Y` where:

- `X` is the number of **visible** products (respecting the filter).
- `Y` is the total number of products.

### 4) Unit tests

Run the existing unit tests and make them pass.

Then add **one** additional unit test that covers a behavior you fixed.

## Commands

Get dependencies:

```bash
flutter pub get
```

Run unit tests:

```bash
flutter test
```

Run app:

```bash
flutter run
```
