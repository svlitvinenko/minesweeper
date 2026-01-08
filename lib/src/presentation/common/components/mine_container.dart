import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';

class MineContainer extends StatelessWidget {
  const MineContainer({
    super.key,
    this.child,
    this.padding,
    this.color,
  });

  final Widget? child;
  final EdgeInsets? padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: Spaces.extraLargeExtent,
            vertical: Spaces.semiMediumExtent,
          ),
      decoration: BoxDecoration(
        color: color ?? Colors.blueGrey.shade100,
        border: Border(
          top: BorderSide(color: Colors.blueGrey.shade50, width: 4),
          left: BorderSide(color: Colors.blueGrey.shade50, width: 4),
          right: BorderSide(color: Colors.blueGrey.shade700, width: 4),
          bottom: BorderSide(color: Colors.blueGrey.shade700, width: 4),
        ),
      ),
      child: child,
    );
  }
}
