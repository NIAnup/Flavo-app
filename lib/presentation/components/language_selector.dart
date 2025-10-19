import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/core/style/text_style.dart';
import '../controllers/language_controller.dart';
import '../../core/theme/app_colors.dart';
import 'trans_text.dart';

class LanguageSelector extends StatelessWidget {
  final bool showAsDialog;
  final bool showCurrentLanguage;
  final VoidCallback? onLanguageChanged;

  const LanguageSelector({
    super.key,
    this.showAsDialog = false,
    this.showCurrentLanguage = true,
    this.onLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (showAsDialog) {
      return _buildDialog(context);
    } else {
      return _buildBottomSheet(context);
    }
  }

  Widget _buildDialog(BuildContext context) {
    return GetBuilder<LanguageController>(
      builder: (controller) {
        return AlertDialog(
          title: TransText('profile.changeLanguage'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: controller.getAvailableLanguages().length,
              itemBuilder: (context, index) {
                final language = controller.getAvailableLanguages()[index];
                final isSelected =
                    controller.currentLanguage == language['code'];

                return ListTile(
                  leading: Text(
                    language['flag']!,
                    style: AppTextStyle.pRegular.copyWith(fontSize: 24),
                  ),
                  title: Text(language['name']!),
                  trailing: isSelected
                      ? Icon(
                          Icons.check,
                          color: AppColor.lightGreenConstant,
                        )
                      : null,
                  onTap: () async {
                    await controller.changeLanguage(language['code']!);
                    Navigator.of(context).pop();
                    onLanguageChanged?.call();
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: TransText('common.cancel'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomSheet(BuildContext context) {
    return GetBuilder<LanguageController>(
      builder: (controller) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              Text(
                'Change Language',
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 18,
                  color: AppColor.blackTextColor,
                ),
              ),
              const SizedBox(height: 16),

              // Language list
              ListView.builder(
                shrinkWrap: true,
                itemCount: controller.getAvailableLanguages().length,
                itemBuilder: (context, index) {
                  final language = controller.getAvailableLanguages()[index];
                  final isSelected =
                      controller.currentLanguage == language['code'];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColor.lightGreenConstant.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: isSelected
                          ? Border.all(
                              color: AppColor.lightGreenConstant, width: 1)
                          : null,
                    ),
                    child: ListTile(
                      leading: Text(
                        language['flag']!,
                        style: AppTextStyle.pRegular.copyWith(fontSize: 24),
                      ),
                      title: Text(language['name']!,
                          style: AppTextStyle.pMedium.copyWith(
                            color: isSelected
                                ? AppColor.lightGreenConstant
                                : AppColor.blackTextColor,
                          )),
                      trailing: isSelected
                          ? Icon(
                              Icons.check_circle,
                              color: AppColor.lightGreenConstant,
                            )
                          : null,
                      onTap: () async {
                        await controller.changeLanguage(language['code']!);
                        Navigator.of(context).pop();
                        onLanguageChanged?.call();
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}

// Simple language button widget
class LanguageButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool showCurrentLanguage;

  const LanguageButton({
    super.key,
    this.onPressed,
    this.showCurrentLanguage = true,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      builder: (controller) {
        final currentLang = controller.getAvailableLanguages().firstWhereOrNull(
            (lang) => lang['code'] == controller.currentLanguage);

        return InkWell(
          onTap: onPressed ?? () => _showLanguageSelector(context),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.lightGreenConstant),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showCurrentLanguage && currentLang != null) ...[
                  Text(
                    currentLang['flag']!,
                    style: AppTextStyle.pRegular.copyWith(fontSize: 16),
                  ),
                  const SizedBox(width: 8),
                ],
                Icon(
                  Icons.language,
                  color: AppColor.lightGreenConstant,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  showCurrentLanguage && currentLang != null
                      ? currentLang['name']!
                      : 'Language',
                  style: AppTextStyle.iBold.copyWith(
                    color: AppColor.lightGreenConstant,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLanguageSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: LanguageSelector(showAsDialog: false),
      ),
    );
  }
}

// Language indicator widget
class LanguageIndicator extends StatelessWidget {
  final double size;
  final bool showText;

  const LanguageIndicator({
    super.key,
    this.size = 24,
    this.showText = false,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      builder: (controller) {
        final currentLang = controller.getAvailableLanguages().firstWhereOrNull(
            (lang) => lang['code'] == controller.currentLanguage);

        if (currentLang == null) return const SizedBox.shrink();

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              currentLang['flag']!,
              style: AppTextStyle.pRegular.copyWith(fontSize: size),
            ),
            if (showText) ...[
              const SizedBox(width: 4),
              Text(
                currentLang['name']!,
                style: AppTextStyle.pMedium.copyWith(
                  fontSize: size * 0.6,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
