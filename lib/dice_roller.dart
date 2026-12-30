import 'dart:math';

import 'package:flutter/material.dart';

/// A stateful widget that displays a die image and rolls it on button press.
class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

// Underscore prefix keeps the state class private to this file.
class _DiceRollerState extends State<DiceRoller> {
  final randomizer = Random();

  // Default dice face shown when the app starts.
  int currentDiceNumber = 5;

  // Generates a random value from 1 to 6 and rebuilds the UI via setState.
  void rollDice() {
    setState(() {
      currentDiceNumber = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/dice-$currentDiceNumber.png', width: 200),
        TextButton(
          onPressed: rollDice,
          child: const Text(
            'Press Me',
            style: TextStyle(
              fontSize: 20,
              color: Color.fromARGB(250, 220, 230, 80),
            ),
          ),
        ),
      ],
    );
  }
}
