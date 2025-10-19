import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/routes/navigation_helper.dart';
import '../../components/auto_trans_text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColor.backgroundColor(context),
      appBar: AppBar(
        backgroundColor: AppColor.lightGreenConstant,
        title: AutoTransText(
          'Blood Collector',
          style: AppTextStyle.pSemiBold.copyWith(
            color: AppColor.whiteColor,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => authController.signOut(),
            icon: const Icon(
              Icons.logout,
              color: AppColor.whiteColor,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => authController.currentUser.value != null
                  ? _buildWelcomeSection(
                      context, authController.currentUser.value!)
                  : const SizedBox.shrink()),
              const SizedBox(height: 32),
              _buildQuickActions(context),
              const SizedBox(height: 32),
              _buildRecentActivity(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context, user) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.lightGreenConstant,
            AppColor.mediumGreenConstant,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.lightGreenConstant.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoTransText(
            'Welcome back,',
            style: AppTextStyle.pRegular.copyWith(
              color: AppColor.whiteColor,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          AutoTransText(
            '${user.firstName} ${user.lastName}',
            style: AppTextStyle.pBold.copyWith(
              color: AppColor.whiteColor,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 8),
          AutoTransText(
            user.email,
            style: AppTextStyle.pRegular.copyWith(
              color: AppColor.whiteColor.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Quick Actions',
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 20,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
          children: [
            _buildActionCard(
              context,
              'Find Donors',
              Icons.people,
              AppColor.blueColor,
              () => NavigationHelper.toFindDonors(),
            ),
            _buildActionCard(
              context,
              'Request Blood',
              Icons.bloodtype,
              AppColor.redColor,
              () => NavigationHelper.toBloodRequest(),
            ),
            _buildActionCard(
              context,
              'My Profile',
              Icons.person,
              AppColor.purpleColor,
              () => NavigationHelper.toProfile(),
            ),
            _buildActionCard(
              context,
              'History',
              Icons.history,
              AppColor.orangeColor,
              () => NavigationHelper.toDonationHistory(),
            ),
            _buildActionCard(
              context,
              'Driver Mode',
              Icons.directions_car,
              AppColor.lightGreenConstant,
              () => NavigationHelper.toMapHome(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColor.cardBackgroudcolor(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),
            AutoTransText(
              title,
              style: AppTextStyle.pSemiBold.copyWith(
                fontSize: 14,
                color: AppColor.textColourDarkBlack(context),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Recent Activity',
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 20,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColor.cardBackgroudcolor(context),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(
                Icons.inbox,
                size: 48,
                color: AppColor.lightGry,
              ),
              const SizedBox(height: 12),
              AutoTransText(
                'No recent activity',
                style: AppTextStyle.pMedium.copyWith(
                  color: AppColor.lightGry,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              AutoTransText(
                'Your recent blood requests and donations will appear here',
                style: AppTextStyle.pRegular.copyWith(
                  color: AppColor.lightGry,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
