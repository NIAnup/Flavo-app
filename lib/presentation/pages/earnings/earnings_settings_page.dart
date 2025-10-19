import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../presentation/components/auto_trans_text.dart';
import '../../../presentation/components/custom_bottom_navigation.dart';

class EarningsSettingsPage extends StatelessWidget {
  const EarningsSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        elevation: 0,
        title: AutoTransText(
          'Earnings & Settings',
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
                  // Earnings Overview Section
                  _buildEarningsOverview(),

                  const SizedBox(height: 30),

                  // Today's Stats Section
                  _buildTodaysStats(),

                  const SizedBox(height: 30),

                  // Earnings History Section
                  _buildEarningsHistory(),

                  const SizedBox(height: 30),

                  // Settings Section
                  _buildSettingsSection(),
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

  Widget _buildEarningsOverview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.lightGreenConstant,
            AppColor.lightGreenConstant.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.lightGreenConstant.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoTransText(
            'Total Earnings',
            style: AppTextStyle.pRegular.copyWith(
              fontSize: 14,
              color: AppColor.whiteColor.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          AutoTransText(
            '₹12,450',
            style: AppTextStyle.pBold.copyWith(
              fontSize: 32,
              color: AppColor.whiteColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildEarningsStat('This Week', '₹3,200', '+15%'),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildEarningsStat('This Month', '₹8,750', '+25%'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEarningsStat(String label, String amount, String change) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          label,
          style: AppTextStyle.pRegular.copyWith(
            fontSize: 12,
            color: AppColor.whiteColor.withOpacity(0.8),
          ),
        ),
        const SizedBox(height: 4),
        AutoTransText(
          amount,
          style: AppTextStyle.pBold.copyWith(
            fontSize: 16,
            color: AppColor.whiteColor,
          ),
        ),
        const SizedBox(height: 2),
        AutoTransText(
          change,
          style: AppTextStyle.pRegular.copyWith(
            fontSize: 10,
            color: AppColor.whiteColor.withOpacity(0.9),
          ),
        ),
      ],
    );
  }

  Widget _buildTodaysStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Today\'s Performance',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.directions_car,
                title: 'Trips Completed',
                value: '8',
                color: AppColor.lightGreenConstant,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                icon: Icons.timer,
                title: 'Online Time',
                value: '6h 30m',
                color: AppColor.orangeColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.star,
                title: 'Rating',
                value: '4.8',
                color: AppColor.lightGreenConstant,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                icon: Icons.currency_rupee,
                title: 'Today\'s Earnings',
                value: '₹1,200',
                color: AppColor.lightGreenConstant,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
          const SizedBox(height: 8),
          AutoTransText(
            value,
            style: AppTextStyle.pBold.copyWith(
              fontSize: 18,
              color: AppColor.blackTextColor,
            ),
          ),
          const SizedBox(height: 4),
          AutoTransText(
            title,
            style: AppTextStyle.pRegular.copyWith(
              fontSize: 12,
              color: AppColor.lightGry,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEarningsHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AutoTransText(
              'Recent Earnings',
              style: AppTextStyle.pBold.copyWith(
                fontSize: 18,
                color: AppColor.blackTextColor,
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.snackbar(
                  'View All',
                  'Full earnings history coming soon',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: AppColor.lightGreenConstant,
                  colorText: AppColor.whiteColor,
                );
              },
              child: AutoTransText(
                'View All',
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 14,
                  color: AppColor.lightGreenConstant,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...List.generate(3, (index) {
          final earnings = [
            {
              'date': 'Today',
              'amount': '₹1,200',
              'trips': '8 trips',
              'status': 'Completed'
            },
            {
              'date': 'Yesterday',
              'amount': '₹950',
              'trips': '6 trips',
              'status': 'Completed'
            },
            {
              'date': '2 days ago',
              'amount': '₹1,100',
              'trips': '7 trips',
              'status': 'Completed'
            },
          ];
          return _buildEarningsItem(earnings[index]);
        }),
      ],
    );
  }

  Widget _buildEarningsItem(Map<String, String> earning) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.lightGreenConstant.withOpacity(0.2),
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
              Icons.currency_rupee,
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
                  earning['date']!,
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 14,
                    color: AppColor.blackTextColor,
                  ),
                ),
                const SizedBox(height: 2),
                AutoTransText(
                  earning['trips']!,
                  style: AppTextStyle.pRegular.copyWith(
                    fontSize: 12,
                    color: AppColor.lightGry,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AutoTransText(
                earning['amount']!,
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 16,
                  color: AppColor.lightGreenConstant,
                ),
              ),
              const SizedBox(height: 2),
              AutoTransText(
                earning['status']!,
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 10,
                  color: AppColor.lightGreenConstant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Settings',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(4, (index) {
          final settings = [
            {
              // 'icon': Icons.person,
              'title': 'Profile Settings',
              'subtitle': 'Manage your profile'
            },
            {
              // 'icon': Icons.notifications,
              'title': 'Notifications',
              'subtitle': 'Notification preferences'
            },
            {
              // 'icon': Icons.security,
              'title': 'Privacy & Security',
              'subtitle': 'Account security settings'
            },
            {
              // 'icon': Icons.help,
              'title': 'Help & Support',
              'subtitle': 'Get help and support'
            },
          ];
          return _buildSettingsItem(Map<String, String>.from(settings[index]));
        }),
      ],
    );
  }

  Widget _buildSettingsItem(Map<String, String> setting) {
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
