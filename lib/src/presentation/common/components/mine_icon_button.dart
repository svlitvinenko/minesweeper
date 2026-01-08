import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/components/mine_container.dart';
import 'package:minesweeper/src/util/function_extension.dart';

class MineIconButton extends StatelessWidget {
  const MineIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final Widget icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GestureDetector(
        onTap: onPressed.withHapticFeedBack,
        child: MineContainer(
          padding: EdgeInsets.zero,
          child: Center(child: icon),
        ),
      ),
    );
  }
}
