import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../presentation/components/auto_trans_text.dart';
import '../../../presentation/components/custom_bottom_navigation.dart';
import '../../../presentation/controllers/navigation_controller.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navController = Get.find<NavigationController>();
    navController.setCurrentIndex(3);

    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        elevation: 0,
        title: AutoTransText(
          'Settings',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 20,
            color: AppColor.blackTextColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Section
                  _buildProfileSection(),

                  const SizedBox(height: 30),

                  // Account Settings Section
                  _buildAccountSettingsSection(),

                  const SizedBox(height: 30),

                  // App Settings Section
                  _buildAppSettingsSection(),

                  const SizedBox(height: 30),

                  // Help & Support Section
                  _buildHelpSupportSection(),
                ],
              ),
            ),
          ),
          // Bottom Navigation
          const CustomBottomNavigation(),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColor.lightGreenConstant.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: AppColor.whiteColor,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  'John Driver',
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 18,
                    color: AppColor.blackTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                AutoTransText(
                  'Driver ID: #12345',
                  style: AppTextStyle.pRegular.copyWith(
                    fontSize: 14,
                    color: AppColor.lightGry,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColor.lightGreenConstant.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AutoTransText(
                    'Active Driver',
                    style: AppTextStyle.pBold.copyWith(
                      fontSize: 12,
                      color: AppColor.lightGreenConstant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Get.snackbar(
                'Edit Profile',
                'Profile editing feature coming soon',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: AppColor.lightGreenConstant,
                colorText: AppColor.whiteColor,
              );
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColor.lightGreenConstant.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.edit,
                color: AppColor.lightGreenConstant,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Account Settings',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(3, (index) {
          final settings = [
            {
              'icon': Icons.person,
              'title': 'Personal Information',
              'subtitle': 'Update your personal details'
            },
            {
              'icon': Icons.security,
              'title': 'Privacy & Security',
              'subtitle': 'Manage your privacy settings'
            },
            {
              'icon': Icons.lock,
              'title': 'Change Password',
              'subtitle': 'Update your account password'
            },
          ];
          return _buildSettingsItem(settings[index]);
        }),
      ],
    );
  }

  Widget _buildAppSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'App Settings',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(3, (index) {
          final settings = [
            {
              'icon': Icons.notifications,
              'title': 'Notifications',
              'subtitle': 'Manage notification preferences'
            },
            {
              'icon': Icons.language,
              'title': 'Language',
              'subtitle': 'Change app language'
            },
            {
              'icon': Icons.dark_mode,
              'title': 'Theme',
              'subtitle': 'Light or dark mode'
            },
          ];
          return _buildSettingsItem(settings[index]);
        }),
      ],
    );
  }

  Widget _buildHelpSupportSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Help & Support',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(3, (index) {
          final settings = [
            {
              // 'icon': Icons.help,
              'title': 'Help Center',
              'subtitle': 'Get help and support'
            },
            {
              // 'icon': Icons.contact_support,
              'title': 'Contact Us',
              'subtitle': 'Reach out to our support team'
            },
            {
              // 'icon': Icons.info,
              'title': 'About App',
              'subtitle': 'App version and information'
            },
          ];
          return _buildSettingsItem(settings[index]);
        }),
      ],
    );
  }

  Widget _buildSettingsItem(var setting) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.lightGry.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.settings,
              color: AppColor.lightGreenConstant,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  setting['title']!,
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 14,
                    color: AppColor.blackTextColor,
                  ),
                ),
                const SizedBox(height: 2),
                AutoTransText(
                  setting['subtitle']!,
                  style: AppTextStyle.pRegular.copyWith(
                    fontSize: 12,
                    color: AppColor.lightGry,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: AppColor.lightGry,
            size: 16,
          ),
        ],
      ),
    );
  }
}
