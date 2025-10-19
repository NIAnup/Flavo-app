import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:myapp/core/theme/app_colors.dart';

enum ToastType { success, error, warning, info }

class CustomToast {
  static void show({required String message, ToastType type = ToastType.info}) {
    Color backgroundColor;
    Color textColor;

    switch (type) {
      case ToastType.success:
        backgroundColor = AppColor.lightGray;
        textColor = AppColor.whiteColor;
        break;
      case ToastType.error:
        backgroundColor = AppColor.redColorAccent;
        textColor = AppColor.whiteColor;
        break;
      case ToastType.warning:
        backgroundColor = AppColor.fatGoldColor;
        textColor = AppColor.whiteColor;
        break;
      case ToastType.info:
        backgroundColor = AppColor.grey75Color;
        textColor = Colors.white;
        break;
    }

    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: 16.0,
    );
  }

  static void showSuccess(String message) {
    show(message: message, type: ToastType.success);
  }

  static void showError(String message) {
    show(message: message, type: ToastType.error);
  }

  static void showWarning(String message) {
    show(message: message, type: ToastType.warning);
  }

  static void showInfo(String message) {
    show(message: message, type: ToastType.info);
  }
}
