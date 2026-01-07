import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:minesweeper/src/util/trigger.dart';

class ConfettiWrapper extends StatefulWidget {
  const ConfettiWrapper({
    super.key,
    required this.trigger,
    required this.child,
  });

  final Trigger trigger;
  final Widget child;

  @override
  State<ConfettiWrapper> createState() => _ConfettiWrapperState();
}

class _ConfettiWrapperState extends State<ConfettiWrapper> {
  late final ConfettiController controllerLeft;
  late final ConfettiController controllerRight;
  @override
  void initState() {
    controllerLeft = ConfettiController(duration: const Duration(seconds: 3));
    controllerRight = ConfettiController(duration: const Duration(seconds: 3));
    widget.trigger.addListener(onTriggered);
    super.initState();
  }

  @override
  void dispose() {
    widget.trigger.removeListener(onTriggered);
    controllerLeft.dispose();
    controllerRight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: widget.child),
        Align(
          alignment: Alignment.bottomLeft,
          child: ConfettiWidget(
            confettiController: controllerLeft,
            blastDirection: -pi / 4,
            emissionFrequency: 0.01,
            numberOfParticles: 50,
            maxBlastForce: 200,
            minBlastForce: 80,
            gravity: 0.2,
          ),
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: ConfettiWidget(
            confettiController: controllerRight,
            blastDirection: -pi * 3 / 4,
            emissionFrequency: 0.01,
            numberOfParticles: 50,
            maxBlastForce: 200,
            minBlastForce: 80,
            gravity: 0.2,
          ),
        ),
      ],
    );
  }

  void onTriggered() {
    controllerLeft.play();
    controllerRight.play();
  }
}
