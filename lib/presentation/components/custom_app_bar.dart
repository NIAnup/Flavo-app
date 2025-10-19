import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/style/text_style.dart';
import 'auto_trans_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final double? elevation;
  final Color? backgroundColor;
  final bool isLightTheme;
  final bool centerTitle;
  final double? titleSpacing;
  final double? leadingWidth;
  final PreferredSizeWidget? bottom;
  final Widget? flexibleSpace;
  final bool automaticallyImplyLeading;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.elevation,
    this.backgroundColor,
    this.isLightTheme = true,
    this.centerTitle = true,
    this.titleSpacing,
    this.leadingWidth,
    this.bottom,
    this.flexibleSpace,
    this.automaticallyImplyLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: AutoTransText(
        title,
        style: AppTextStyle.pSemiBold.copyWith(
          color: isLightTheme
              ? AppColor.textColourDarkBlack(context)
              : AppColor.whiteColor,
          fontSize: 18,
        ),
      ),
      leading: leading,
      actions: actions,
      elevation: elevation ?? 0,
      backgroundColor: backgroundColor ??
          (isLightTheme
              ? AppColor.backgroundColor(context)
              : AppColor.lightGreenConstant),
      centerTitle: centerTitle,
      titleSpacing: titleSpacing,
      leadingWidth: leadingWidth,
      bottom: bottom,
      flexibleSpace: flexibleSpace,
      automaticallyImplyLeading: automaticallyImplyLeading,
      systemOverlayStyle: isLightTheme
          ? null
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
            ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );
}

/// Custom AppBar with back button
class CustomAppBarWithBack extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final double? elevation;
  final Color? backgroundColor;
  final bool isLightTheme;
  final bool centerTitle;
  final double? titleSpacing;
  final double? leadingWidth;
  final PreferredSizeWidget? bottom;
  final Widget? flexibleSpace;
  final VoidCallback? onBackPressed;

  const CustomAppBarWithBack({
    super.key,
    required this.title,
    this.actions,
    this.elevation,
    this.backgroundColor,
    this.isLightTheme = true,
    this.centerTitle = true,
    this.titleSpacing,
    this.leadingWidth,
    this.bottom,
    this.flexibleSpace,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: AutoTransText(
        title,
        style: AppTextStyle.pSemiBold.copyWith(
          color: isLightTheme
              ? AppColor.textColourDarkBlack(context)
              : AppColor.whiteColor,
          fontSize: 18,
        ),
      ),
      leading: onBackPressed != null
          ? IconButton(
              onPressed: onBackPressed,
              icon: Icon(
                Icons.arrow_back_ios,
                color: isLightTheme
                    ? AppColor.textColourDarkBlack(context)
                    : AppColor.whiteColor,
              ),
            )
          : null,
      actions: actions,
      elevation: elevation ?? 0,
      backgroundColor: backgroundColor ??
          (isLightTheme
              ? AppColor.backgroundColor(context)
              : AppColor.lightGreenConstant),
      centerTitle: centerTitle,
      titleSpacing: titleSpacing,
      leadingWidth: leadingWidth,
      bottom: bottom,
      flexibleSpace: flexibleSpace,
      automaticallyImplyLeading: onBackPressed == null,
      systemOverlayStyle: isLightTheme
          ? null
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
            ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );
}

/// Custom AppBar with menu button
class CustomAppBarWithMenu extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final double? elevation;
  final Color? backgroundColor;
  final bool isLightTheme;
  final bool centerTitle;
  final double? titleSpacing;
  final double? leadingWidth;
  final PreferredSizeWidget? bottom;
  final Widget? flexibleSpace;
  final VoidCallback? onMenuPressed;

  const CustomAppBarWithMenu({
    super.key,
    required this.title,
    this.actions,
    this.elevation,
    this.backgroundColor,
    this.isLightTheme = true,
    this.centerTitle = true,
    this.titleSpacing,
    this.leadingWidth,
    this.bottom,
    this.flexibleSpace,
    this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: AutoTransText(
        title,
        style: AppTextStyle.pSemiBold.copyWith(
          color: isLightTheme
              ? AppColor.textColourDarkBlack(context)
              : AppColor.whiteColor,
          fontSize: 18,
        ),
      ),
      leading: onMenuPressed != null
          ? IconButton(
              onPressed: onMenuPressed,
              icon: Icon(
                Icons.menu,
                color: isLightTheme
                    ? AppColor.textColourDarkBlack(context)
                    : AppColor.whiteColor,
              ),
            )
          : null,
      actions: actions,
      elevation: elevation ?? 0,
      backgroundColor: backgroundColor ??
          (isLightTheme
              ? AppColor.backgroundColor(context)
              : AppColor.lightGreenConstant),
      centerTitle: centerTitle,
      titleSpacing: titleSpacing,
      leadingWidth: leadingWidth,
      bottom: bottom,
      flexibleSpace: flexibleSpace,
      automaticallyImplyLeading: onMenuPressed == null,
      systemOverlayStyle: isLightTheme
          ? null
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
            ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );
}

/// Custom AppBar with close button
class CustomAppBarWithClose extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final double? elevation;
  final Color? backgroundColor;
  final bool isLightTheme;
  final bool centerTitle;
  final double? titleSpacing;
  final double? leadingWidth;
  final PreferredSizeWidget? bottom;
  final Widget? flexibleSpace;
  final VoidCallback? onClosePressed;

  const CustomAppBarWithClose({
    super.key,
    required this.title,
    this.actions,
    this.elevation,
    this.backgroundColor,
    this.isLightTheme = true,
    this.centerTitle = true,
    this.titleSpacing,
    this.leadingWidth,
    this.bottom,
    this.flexibleSpace,
    this.onClosePressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: AutoTransText(
        title,
        style: AppTextStyle.pSemiBold.copyWith(
          color: isLightTheme
              ? AppColor.textColourDarkBlack(context)
              : AppColor.whiteColor,
          fontSize: 18,
        ),
      ),
      leading: onClosePressed != null
          ? IconButton(
              onPressed: onClosePressed,
              icon: Icon(
                Icons.close,
                color: isLightTheme
                    ? AppColor.textColourDarkBlack(context)
                    : AppColor.whiteColor,
              ),
            )
          : null,
      actions: actions,
      elevation: elevation ?? 0,
      backgroundColor: backgroundColor ??
          (isLightTheme
              ? AppColor.backgroundColor(context)
              : AppColor.lightGreenConstant),
      centerTitle: centerTitle,
      titleSpacing: titleSpacing,
      leadingWidth: leadingWidth,
      bottom: bottom,
      flexibleSpace: flexibleSpace,
      automaticallyImplyLeading: onClosePressed == null,
      systemOverlayStyle: isLightTheme
          ? null
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
            ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );
}
