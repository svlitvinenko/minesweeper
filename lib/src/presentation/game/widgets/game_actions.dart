import 'package:flutter/material.dart';

class GameActions extends StatelessWidget {
  const GameActions({
    super.key,
    required this.onRestartPressed,
  });

  final void Function() onRestartPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: onRestartPressed,
        child: Text('Restart'),
      ),
    );
  }
}
