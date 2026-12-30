# Lab2-MobileDev — Dice Roll App

A Flutter application that renders a gradient background with an interactive die. Tapping the button generates a random number from 1 to 6 using `dart:math` and updates the displayed die face via `StatefulWidget` and `setState`.

## Features

- Vertical linear gradient background (`Color.fromARGB(255, 15, 58, 94)` to `Color.fromARGB(255, 134, 34, 42)`)
- Stateful `DiceRoller` widget starting at die face `5`
- Random roll logic (`1`–`6`) using `Random().nextInt(6) + 1`
- Six bundled dice image assets (`assets/dice-1.png` through `assets/dice-6.png`)
- Widget test verifying initial rendering and randomized image updates on tap

## Project Structure

- `lib/main.dart` — Application entry point (`main`) and `DiceRollApp` root widget
- `lib/gradient_container.dart` — `GradientContainer` layout widget centering the `DiceRoller`
- `lib/dice_roller.dart` — `DiceRoller` stateful widget handling random rolls and UI updates
- `assets/dice-1.png` .. `assets/dice-6.png` — Dice face image assets declared in `pubspec.yaml`
- `test/widget_test.dart` — Widget test covering initial state and rolling behavior

## Getting Started

Run the following commands from the project root:

```bash
# Install dependencies
flutter pub get

# Run the application
flutter run

# Run static analysis
flutter analyze

# Run widget tests
flutter test
```
