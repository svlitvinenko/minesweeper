import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/dimensions/interface_scales.dart';

class ConstrainedBody extends StatelessWidget {
  final Widget child;
  final InterfaceScales? maxScale;
  final Alignment? alignment;
  final double? maxHeight;
  final Clip clipBehavior;
  const ConstrainedBody({
    super.key,
    required this.child,
    this.maxScale,
    this.alignment,
    this.maxHeight,
    this.clipBehavior = Clip.none,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final InterfaceScales scale = maxScale ?? InterfaceScales.suitableFor(size: constraints.biggest);
        final double maxWidth = scale.minWidth;
        final double maxHeight = this.maxHeight ?? constraints.maxHeight;
        return Align(
          alignment: alignment ?? Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxWidth > 0 ? maxWidth : constraints.maxWidth,
              maxHeight: maxHeight,
            ),
            child: ClipRect(
              clipBehavior: clipBehavior,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
