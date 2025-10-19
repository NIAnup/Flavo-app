import 'dart:developer' as developer;
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/core/theme/app_colors.dart';

class DebugTool {
 
  static void log(String message, {
    String name = 'MyApp',
    int level = 800, 
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: name,
      level: level,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void info(String message, {String name = 'MyApp'}) {
    log(message, name: name, level: 800);
  }

  static void warning(String message, {String name = 'MyApp'}) {
    log(message, name: name, level: 900);
  }

  static void error(String message, {String name = 'MyApp', Object? error, StackTrace? stackTrace}) {
    log(message, name: name, level: 1000, error: error, stackTrace: stackTrace);
  }


}
void kDebugPrint(data) {
  if (kDebugMode) {
    print(data);
  }
}

void showLog(String msg) {
  if (kDebugMode) {
    log(msg);
  }
}

bool isValidNumber(String inputStr) {
  try {
    int.parse(inputStr);
    return true;
  } catch (e) {
    try {
      double.parse(inputStr);
      return true;
    } catch (e) {
      return false;
    }
  }
}
String formatTime(String timeString) {
  try {
    // Assuming `selectedTime.value` is in 'HH:mm' format (like 23:30 for 11:30 PM)
    kDebugPrint(timeString);
    final parsedTime = DateFormat('HH:mm a').parse(timeString);
    kDebugPrint(parsedTime);
    // Formatting to the 'hh:mm a' format, e.g., 11:30 PM
    return DateFormat('hh:mm a').format(parsedTime);
  } catch (e) {
    // If parsing fails, return the original string
    return timeString;
  }
}

// void launchURLBrowser(String billUrl,String errorLink) async {
//   kDebugPrint("Redirecting to --> $billUrl");
//   showLoadingDialog();
//   if (billUrl.isNotEmpty) {
//     var url = Uri.parse(billUrl);
//     try {
//       if (await canLaunchUrl(url)) {
//         hideLoadingDialog();
//         await launchUrl(url);
//       } else {
//         hideLoadingDialog();
//         await launchUrl(Uri.parse(errorLink));
//         throw 'Could not launch $url';
//       }
//     }catch(e){
//       hideLoadingDialog();
//       await launchUrl(Uri.parse(errorLink));
//     }
//   }
// }

bool isLightTheme(context){
  return Theme.of(context).scaffoldBackgroundColor==AppColor.whiteColor;
}