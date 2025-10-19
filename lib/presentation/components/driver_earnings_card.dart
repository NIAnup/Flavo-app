import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/style/text_style.dart';
import '../../core/utils/screen_size/screen_size_ext.dart';
import 'auto_trans_text.dart';

class DriverEarningsCard extends StatelessWidget {
  final String todayEarnings;
  final String weeklyEarnings;
  final String monthlyEarnings;
  final int completedRequests;
  final int pendingRequests;
  final VoidCallback? onViewDetails;

  const DriverEarningsCard({
    super.key,
    required this.todayEarnings,
    required this.weeklyEarnings,
    required this.monthlyEarnings,
    required this.completedRequests,
    required this.pendingRequests,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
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
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          _buildHeader(context),

          // Earnings grid
          _buildEarningsGrid(context),

          // Stats
          _buildStats(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.lightGreenConstant.withOpacity(0.1),
            AppColor.whiteColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.account_balance_wallet,
              color: AppColor.lightGreenConstant,
              size: 20.w,
            ),
          ),

          SizedBox(width: 12.w),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  'Earnings Dashboard',
                  style: AppTextStyle.pSemiBold.copyWith(
                    fontSize: 16.sp,
                    color: AppColor.textColourDarkBlack(context),
                  ),
                ),
                SizedBox(height: 2.h),
                AutoTransText(
                  'Track your blood test collections',
                  style: AppTextStyle.pRegular.copyWith(
                    fontSize: 12.sp,
                    color: AppColor.lightGry,
                  ),
                ),
              ],
            ),
          ),

          // View details button
          if (onViewDetails != null)
            GestureDetector(
              onTap: onViewDetails,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: AutoTransText(
                  'Details',
                  style: AppTextStyle.pMedium.copyWith(
                    fontSize: 10.sp,
                    color: AppColor.lightGreenConstant,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEarningsGrid(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          // Today's earnings
          Expanded(
            child: _buildEarningsItem(
              context,
              title: 'Today',
              amount: todayEarnings,
              icon: Icons.today,
              color: AppColor.lightGreenConstant,
            ),
          ),

          SizedBox(width: 12.w),

          // Weekly earnings
          Expanded(
            child: _buildEarningsItem(
              context,
              title: 'This Week',
              amount: weeklyEarnings,
              icon: Icons.date_range,
              color: AppColor.lightGry,
            ),
          ),

          SizedBox(width: 12.w),

          // Monthly earnings
          Expanded(
            child: _buildEarningsItem(
              context,
              title: 'This Month',
              amount: monthlyEarnings,
              icon: Icons.calendar_month,
              color: AppColor.lightGry,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEarningsItem(
    BuildContext context, {
    required String title,
    required String amount,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 20.w,
          ),
          SizedBox(height: 8.h),
          AutoTransText(
            title,
            style: AppTextStyle.pMedium.copyWith(
              fontSize: 10.sp,
              color: AppColor.lightGry,
            ),
          ),
          SizedBox(height: 4.h),
          AutoTransText(
            amount,
            style: AppTextStyle.pBold.copyWith(
              fontSize: 14.sp,
              color: color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.lightGry.withOpacity(0.05),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          // Completed requests
          Expanded(
            child: _buildStatItem(
              context,
              icon: Icons.check_circle,
              label: 'Completed',
              value: completedRequests.toString(),
              color: AppColor.lightGreenConstant,
            ),
          ),

          Container(
            width: 1,
            height: 30.h,
            color: AppColor.lightGry.withOpacity(0.3),
          ),

          // Pending requests
          Expanded(
            child: _buildStatItem(
              context,
              icon: Icons.pending,
              label: 'Pending',
              value: pendingRequests.toString(),
              color: AppColor.lightGry,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: color,
          size: 16.w,
        ),
        SizedBox(width: 6.w),
        Column(
          children: [
            AutoTransText(
              value,
              style: AppTextStyle.pBold.copyWith(
                fontSize: 16.sp,
                color: color,
              ),
            ),
            AutoTransText(
              label,
              style: AppTextStyle.pMedium.copyWith(
                fontSize: 10.sp,
                color: AppColor.lightGry,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
