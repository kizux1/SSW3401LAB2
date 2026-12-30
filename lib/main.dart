import 'package:flutter/material.dart';

import 'gradient_container.dart';

// Entry point of the Dice Roll application.
void main() {
  runApp(const DiceRollApp());
}

/// Root widget wrapping the app scaffold and [GradientContainer].
class DiceRollApp extends StatelessWidget {
  const DiceRollApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(splashFactory: InkRipple.splashFactory),
      home: const Scaffold(body: GradientContainer()),
    );
  }
}
