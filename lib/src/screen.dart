import 'dart:ui';

import 'c.dart';

class Screen extends C {
  /// Screen width
  static double get width =>
      PlatformDispatcher.instance.views.first.physicalSize.width /
      PlatformDispatcher.instance.views.first.devicePixelRatio;

  static double get height =>
      PlatformDispatcher.instance.views.first.physicalSize.height /
      PlatformDispatcher.instance.views.first.devicePixelRatio;

  static double get w => width;

  static double get h => height;

  static double get widthHalf => width / 2;

  static double get heightHalf => height / 2;

  static double get goldenWidth => w - w * (1 / 1.618);
}
