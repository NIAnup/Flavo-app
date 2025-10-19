import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:myapp/core/theme/app_colors.dart';
import 'package:myapp/core/utils/screen_size/screen_size_ext.dart';
import 'package:myapp/core/utils/tools/design_configuration.dart';

void showLoadingDialog() {
  Future.delayed(const Duration(milliseconds: 0), () {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) {
        return Center(
          child: Material(
            color: AppColor.transparentColor,
            child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.all(8),
              child: Stack(
                children: [
                  Center(
                    child: Lottie.asset(
                      DesignConfiguration.setLottiePath("message_loader"),
                      width: 60.sp,
                      height: 60.sp,
                    ),
                  ),
                  (Platform.isIOS)
                      ? Positioned(
                          top: 0,
                          right: 0,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              right: 20.0,
                              top: 50,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                // Add your logic to close the loader
                                Get.back(); // If using GetX
                              },
                              child: const Icon(
                                Icons.close,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      : SizedBox(),
                ],
              ),
            ),
          ),
        );
      },
    );
  });
}

void hideLoadingDialog() {
  Get.back();
}
