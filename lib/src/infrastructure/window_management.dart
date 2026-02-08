import 'dart:io';
import 'dart:ui';

import 'package:window_manager/window_manager.dart';

abstract final class WindowManagement {
  const WindowManagement._();

  static Future<void> initialize() async {
    if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      await windowManager.ensureInitialized();

      WindowOptions windowOptions = const WindowOptions(
        size: Size(360, 640),
        center: true,
        title: "Minesweeper",
      );

      windowManager.waitUntilReadyToShow(windowOptions, () async {
        await windowManager.setAspectRatio(9 / 16);
        await windowManager.show();
        await windowManager.focus();
      });
    }
  }
}
