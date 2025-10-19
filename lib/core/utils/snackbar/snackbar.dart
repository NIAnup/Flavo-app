import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:myapp/core/theme/app_colors.dart';

class CustomSnackBar{
  static warningSnackBar({@required BuildContext? context, String? message}){
    Fluttertoast.showToast(
        msg: message??"Warning",
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: true? AppColor.whiteColor:AppColor.blackColor,
        textColor: true? AppColor.blackColor:AppColor.whiteColor,
        fontSize: 16.0
    );
}

  static errorSnackBar({@required BuildContext? context, String? message}){
    Fluttertoast.showToast(
        msg: message??"Error",
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: true? AppColor.whiteColor:AppColor.blackColor,
        textColor: true? AppColor.blackColor:AppColor.whiteColor,
        fontSize: 16.0
    );
    }

  static successSnackBar({@required BuildContext? context, String? message}){
    Fluttertoast.showToast(
        msg: message??"Success",
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: true? AppColor.whiteColor:AppColor.blackColor,
        textColor: true? AppColor.blackColor:AppColor.whiteColor,
        fontSize: 16.0
    );
  }

  static customSnackBar({@required BuildContext? context, String? message, @required String? title, @required Color? color , @required Icon? icon}){
    Fluttertoast.showToast(
        msg: title??"",
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColor.textColor(context),
        textColor: AppColor.backgroundColor(context),
        fontSize: 16.0
    );
  }




}

