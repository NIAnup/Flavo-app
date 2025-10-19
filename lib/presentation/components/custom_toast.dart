import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:myapp/core/theme/app_colors.dart';

enum ToastType { success, error, warning, info }

class CustomToast {
  static void show({
    required String message,
    ToastType type = ToastType.info,
  }) {
    Color backgroundColor;
    Color textColor;

    switch (type) {
      case ToastType.success:
        backgroundColor = AppColor.leaveGreen;
        textColor = AppColor.leaveGreen;
        break;
      case ToastType.error:
        backgroundColor = AppColor.redColorAccent;
        textColor = AppColor.redColorAccent;
        break;
      case ToastType.warning:
        backgroundColor = AppColor.fatGoldColor;
        textColor = AppColor.fatGoldColor;
        break;
      case ToastType.info:
      default:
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
}
