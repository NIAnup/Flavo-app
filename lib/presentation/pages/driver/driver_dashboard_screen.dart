import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/map_controller.dart' as app;
import '../../components/custom_app_bar.dart';
import '../../components/driver_earnings_card.dart';
import '../../components/incoming_request_card.dart';
import '../../components/auto_trans_text.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/utils/screen_size/screen_size_ext.dart';

class DriverDashboardScreen extends StatelessWidget {
  const DriverDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app.MapController mapController = Get.find<app.MapController>();

    return Scaffold(
      backgroundColor: AppColor.backgroundColor(context),
      appBar: CustomAppBarWithBack(
        title: 'Driver Dashboard',
        isLightTheme: true,
        onBackPressed: () => Get.back(),
        actions: [
          IconButton(
            onPressed: () => _showSettings(context),
            icon: Icon(
              Icons.settings,
              color: AppColor.textColourDarkBlack(context),
            ),
          ),
        ],
      ),
      body: Obx(() => SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Driver status card
                _buildDriverStatusCard(context, mapController),

                SizedBox(height: 16.h),

                // Earnings card
                DriverEarningsCard(
                  todayEarnings: mapController.todayEarnings,
                  weeklyEarnings: '₹2,500', // This would come from Firebase
                  monthlyEarnings: '₹12,000', // This would come from Firebase
                  completedRequests: mapController.completedRequests,
                  pendingRequests: mapController.pendingRequests,
                  onViewDetails: () => _showEarningsDetails(context),
                ),

                SizedBox(height: 16.h),

                // Recent requests
                _buildRecentRequestsSection(context, mapController),

                SizedBox(height: 16.h),

                // Quick actions
                _buildQuickActions(context, mapController),
              ],
            ),
          )),
    );
  }

  Widget _buildDriverStatusCard(
      BuildContext context, app.MapController mapController) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.lightGreenConstant.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 2,
          ),
        ],
        border: Border.all(
          color: AppColor.lightGreenConstant.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Status toggle
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoTransText(
                      'Driver Status',
                      style: AppTextStyle.pSemiBold.copyWith(
                        fontSize: 16.sp,
                        color: AppColor.textColourDarkBlack(context),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    AutoTransText(
                      mapController.isOnline
                          ? 'You are online and receiving requests'
                          : 'You are offline',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 12.sp,
                        color: AppColor.lightGry,
                      ),
                    ),
                  ],
                ),
              ),

              // Toggle switch
              GestureDetector(
                onTap: () => mapController.toggleDriverStatus(),
                child: Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: mapController.isOnline
                        ? AppColor.lightGreenConstant
                        : AppColor.lightGry,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: mapController.isOnline
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    children: [
                      Container(
                        width: 26.w,
                        height: 26.w,
                        margin: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppColor.whiteColor,
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Driver info
          Row(
            children: [
              // Avatar
              Container(
                width: 50.w,
                height: 50.w,
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(
                  Icons.person,
                  color: AppColor.lightGreenConstant,
                  size: 25.w,
                ),
              ),

              SizedBox(width: 12.w),

              // Driver details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoTransText(
                      'Welcome, ${mapController.driverName}',
                      style: AppTextStyle.pSemiBold.copyWith(
                        fontSize: 14.sp,
                        color: AppColor.textColourDarkBlack(context),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    AutoTransText(
                      'Blood Collection Driver',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 12.sp,
                        color: AppColor.lightGry,
                      ),
                    ),
                  ],
                ),
              ),

              // Navigation toggle
              GestureDetector(
                onTap: () => mapController.toggleNavigation(),
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: mapController.isNavigating
                        ? AppColor.lightGreenConstant
                        : AppColor.lightGry.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    mapController.isNavigating
                        ? Icons.navigation
                        : Icons.navigation_outlined,
                    color: mapController.isNavigating
                        ? AppColor.whiteColor
                        : AppColor.lightGry,
                    size: 20.w,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentRequestsSection(
      BuildContext context, app.MapController mapController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AutoTransText(
              'Recent Requests',
              style: AppTextStyle.pSemiBold.copyWith(
                fontSize: 16.sp,
                color: AppColor.textColourDarkBlack(context),
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () => _showAllRequests(context),
              child: AutoTransText(
                'View All',
                style: AppTextStyle.pMedium.copyWith(
                  fontSize: 12.sp,
                  color: AppColor.lightGreenConstant,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),

        // Sample incoming request
        IncomingRequestCard(
          requestId: 'req_001',
          requesterName: 'John Doe',
          bloodTestInfo: 'Complete Blood Count (CBC)',
          price: '₹500',
          address: '123 Main Street, Mumbai, Maharashtra 400001',
          distance: 2.5,
          onAccept: () => mapController.acceptRequest(),
          onReject: () => mapController.rejectRequest(),
        ),

        SizedBox(height: 8.h),

        IncomingRequestCard(
          requestId: 'req_002',
          requesterName: 'Jane Smith',
          bloodTestInfo: 'Blood Sugar Test',
          price: '₹300',
          address: '456 Park Avenue, Delhi, Delhi 110001',
          distance: 1.8,
          onAccept: () => mapController.acceptRequest(),
          onReject: () => mapController.rejectRequest(),
        ),
      ],
    );
  }

  Widget _buildQuickActions(
      BuildContext context, app.MapController mapController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Quick Actions',
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 16.sp,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            // Go to map
            Expanded(
              child: _buildQuickActionButton(
                context,
                icon: Icons.map,
                label: 'Go to Map',
                color: AppColor.lightGreenConstant,
                onTap: () => Get.back(),
              ),
            ),

            SizedBox(width: 12.w),

            // View earnings
            Expanded(
              child: _buildQuickActionButton(
                context,
                icon: Icons.account_balance_wallet,
                label: 'View Earnings',
                color: AppColor.lightGry,
                onTap: () => _showEarningsDetails(context),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            // Complete request
            Expanded(
              child: _buildQuickActionButton(
                context,
                icon: Icons.check_circle,
                label: 'Complete Request',
                color: AppColor.lightGreenConstant,
                onTap: () => mapController.completeRequest('req_001'),
              ),
            ),

            SizedBox(width: 12.w),

            // Settings
            Expanded(
              child: _buildQuickActionButton(
                context,
                icon: Icons.settings,
                label: 'Settings',
                color: AppColor.lightGry,
                onTap: () => _showSettings(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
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
              size: 24.w,
            ),
            SizedBox(height: 8.h),
            AutoTransText(
              label,
              style: AppTextStyle.pMedium.copyWith(
                fontSize: 12.sp,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    Get.snackbar(
      'Settings',
      'Settings feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.lightGreenConstant,
      colorText: AppColor.whiteColor,
    );
  }

  void _showEarningsDetails(BuildContext context) {
    Get.snackbar(
      'Earnings Details',
      'Detailed earnings view coming soon',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.lightGreenConstant,
      colorText: AppColor.whiteColor,
    );
  }

  void _showAllRequests(BuildContext context) {
    Get.snackbar(
      'All Requests',
      'Request history view coming soon',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.lightGreenConstant,
      colorText: AppColor.whiteColor,
    );
  }
}
