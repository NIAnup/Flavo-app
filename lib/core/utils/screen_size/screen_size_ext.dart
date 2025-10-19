import 'dart:math';

import 'package:myapp/core/utils/screen_size/device.dart';

extension DeviceExt on num {
  double get cm => this * 37.8;

  double get mm => this * 3.78;

  double get Q => this * 0.945;

  double get inches => this * 96;

  double get pc => this * 16;

  double get pt => this * inches / 72;

  double get px => this.toDouble();

  double get vmin => this * min(Device.height, Device.width) / 100;

  double get vmax => this * max(Device.height, Device.width) / 100;

  double get h => this * Device.height / 100;

  double get w => this * Device.width / 100;

  double get sh => this * Device.safeHeight / 100;

  double get sw => this * Device.safeWidth / 100;

  double get sp =>
      this *
      (((h + w) + (Device.pixelRatio * Device.aspectRatio)) / 2.08) /
      100;

  double get dp => this * (w * 160) / Device.pixelRatio;

  double get spa =>
      this * (((h + w) + (240 * Device.aspectRatio)) / 2.08) / 100;
}
