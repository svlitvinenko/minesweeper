import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:minesweeper/src/domain/models/difficulty.dart';
import 'package:minesweeper/src/domain/models/minesweeper_state.dart';
import 'package:minesweeper/src/domain/models/progress_entity.dart';

final class Minesweeper extends ValueNotifier<MinesweeperState> {
  Minesweeper({
    required Difficulty difficulty,
  }) : super(MinesweeperState.empty(difficulty: difficulty)) {
    addListener(onChanged);
  }

  Timer? _deadlineTimer;

  Difficulty get difficulty => value.difficulty;

  void reset({required Difficulty difficulty}) {
    value = MinesweeperState.empty(difficulty: difficulty);
  }

  void onChanged() {
    final value = this.value;
    switch (value.progress) {
      case NotStarted():
        _deadlineTimer?.cancel();
        _deadlineTimer = null;
      case Lost():
        _deadlineTimer?.cancel();
        _deadlineTimer = null;
      case Won():
        _deadlineTimer?.cancel();
        _deadlineTimer = null;
      case Progress():
        _deadlineTimer ??= Timer(
          difficulty.duration,
          () {
            _deadlineTimer?.cancel();
            _deadlineTimer = null;
            final MinesweeperState value = this.value;
            switch (value.progress) {
              case NotStarted():
                return;
              case Lost():
                return;
              case Won():
                return;
              case Progress():
                this.value = value.openAllBombs();
            }
          },
        );
    }
  }
}
