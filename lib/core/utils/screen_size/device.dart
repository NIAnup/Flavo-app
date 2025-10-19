import 'package:flutter/material.dart';

class Device {
  static late MediaQueryData _mediaQueryData;
  static bool isInitialized = false;
  static late double height;

  static late double width;

  static late double safeHeight;

  static late double safeWidth;

  static late double pixelRatio;

  static late double aspectRatio;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    height = _mediaQueryData.size.height;
    width = _mediaQueryData.size.width;
    pixelRatio = _mediaQueryData.devicePixelRatio;
    aspectRatio = _mediaQueryData.size.aspectRatio;

    final safeArea = _mediaQueryData.padding;
    safeHeight = height - safeArea.top - safeArea.bottom;
    safeWidth = width - safeArea.left - safeArea.right;
  }
}
