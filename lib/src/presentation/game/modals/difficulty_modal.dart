import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:minesweeper/src/domain/models/difficulty.dart';
import 'package:minesweeper/src/presentation/common/components/constrained_body.dart';
import 'package:minesweeper/src/presentation/common/components/mine_container.dart';
import 'package:minesweeper/src/presentation/common/components/spacing.dart';
import 'package:minesweeper/src/presentation/common/dimensions/insets.dart';
import 'package:minesweeper/src/presentation/common/dimensions/interface_scales.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';
import 'package:minesweeper/src/util/function_extension.dart';

Future<Difficulty?> showDifficultyModal(BuildContext context) {
  return showDialog(context: context, builder: (_) => _DifficultyModalBody());
}

class _DifficultyModalBody extends StatelessWidget {
  const _DifficultyModalBody();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: context.safe,
        child: ConstrainedBody(
          maxScale: InterfaceScales.medium,
          alignment: Alignment.center,
          child: Material(
            child: MineContainer(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: Spaces.mediumExtent),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Choose difficulty',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: Spaces.giantExtent),
                    ...Difficulty.values.map(
                      (difficulty) {
                        return MineContainer(
                          padding: EdgeInsets.zero,
                          child: ListTile(
                            title: Text(
                              switch (difficulty) {
                                Difficulty.monkey => 'Monkey',
                                Difficulty.easy => 'Easy',
                                Difficulty.medium => 'Medium',
                                Difficulty.hard => 'Hard',
                                Difficulty.hell => 'Hell',
                              },
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            leading: Text(
                              switch (difficulty) {
                                Difficulty.monkey => '🐒',
                                Difficulty.easy => '🌱',
                                Difficulty.medium => '⚡',
                                Difficulty.hard => '💀',
                                Difficulty.hell => '🔥',
                              },
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                height: 1.0,
                              ),
                            ),
                            trailing: IntrinsicWidth(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/mine.svg',
                                        width: Spaces.mediumExtent,
                                        height: Spaces.mediumExtent,
                                      ),
                                      SizedBox(width: Spaces.smallExtent),
                                      Text(
                                        'x${difficulty.mines.toString().padLeft(2, '0')}',
                                        style: Theme.of(context).textTheme.labelSmall,
                                      ),
                                    ],
                                  ),
                                  Spacing.tiny(),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/grid.svg',
                                        width: Spaces.mediumExtent,
                                        height: Spaces.mediumExtent,
                                      ),
                                      SizedBox(width: Spaces.smallExtent),
                                      Text(
                                        '${difficulty.size}x${difficulty.size}',
                                        style: Theme.of(context).textTheme.labelSmall,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            onTap: () {
                              Navigator.of(context).pop(difficulty);
                            }.withHapticFeedBack,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
