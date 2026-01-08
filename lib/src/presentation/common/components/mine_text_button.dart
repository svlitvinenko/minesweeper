import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/components/mine_container.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';
import 'package:minesweeper/src/util/function_extension.dart';

class MineTextButton extends StatelessWidget {
  const MineTextButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed.withHapticFeedBack,
      child: MineContainer(
        padding: const EdgeInsets.only(
            left: Spaces.extraLargeExtent,
            right: Spaces.mediumExtent,
            top: Spaces.semiMediumExtent,
            bottom: Spaces.semiMediumExtent,
          ),
        child: Row(
          children: [
            Expanded(child: Text(text)),
            Icon(
              Icons.chevron_right,
              size: Spaces.giantExtent,
            ),
          ],
        ),
      ),
    );
  }
}
