import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/style/text_style.dart';

class WideButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;
  final double? height;
  final IconData? icon;
  final bool isOutlined;

  const WideButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.backgroundColor,
    this.textColor,
    this.height,
    this.icon,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height ?? 56,
      child: isOutlined
          ? OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: backgroundColor ?? AppColor.lightGreenConstant,
                  width: 2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _buildButtonContent(context),
            )
          : ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor ?? AppColor.lightGreenConstant,
                foregroundColor: textColor ?? AppColor.whiteColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                disabledBackgroundColor: AppColor.lightGrey,
              ),
              child: _buildButtonContent(context),
            ),
    );
  }

  Widget _buildButtonContent(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(AppColor.whiteColor),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 24,
            color: isOutlined
                ? (backgroundColor ?? AppColor.lightGreenConstant)
                : (textColor ?? AppColor.whiteColor),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTextStyle.pSemiBold.copyWith(
              fontSize: 16,
              color: isOutlined
                  ? (backgroundColor ?? AppColor.lightGreenConstant)
                  : (textColor ?? AppColor.whiteColor),
            ),
          ),
        ],
      );
    }

    return Text(
      text,
      style: AppTextStyle.pSemiBold.copyWith(
        fontSize: 16,
        color: isOutlined
            ? (backgroundColor ?? AppColor.lightGreenConstant)
            : (textColor ?? AppColor.whiteColor),
      ),
    );
  }
}
