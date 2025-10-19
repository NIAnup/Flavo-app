import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/style/text_style.dart';
import '../../core/utils/screen_size/screen_size_ext.dart';
import 'auto_trans_text.dart';
import 'wide_button.dart';

class IncomingRequestPanel extends StatelessWidget {
  final String requestId;
  final String requesterName;
  final String userLocation;
  final String bloodTestInfo;
  final String price;
  final String userAddress;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;
  final bool isLoading;
  final bool isExpanded;
  final VoidCallback? onToggleExpanded;

  const IncomingRequestPanel({
    super.key,
    required this.requestId,
    required this.requesterName,
    required this.userLocation,
    required this.bloodTestInfo,
    required this.price,
    required this.userAddress,
    this.onAccept,
    this.onReject,
    this.isLoading = false,
    this.isExpanded = false,
    this.onToggleExpanded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 300,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      // constraints: BoxConstraints(
      //   minWidth: 100.w,
      //   maxWidth: double.infinity,
      // ),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColor.lightGreenConstant.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with notification indicator
          _buildHeader(context),

          // Request details
          if (isExpanded) _buildRequestDetails(context),

          // Action buttons
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.lightGreenConstant.withOpacity(0.1),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Row(
        children: [
          // Notification icon with animation
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_active,
              color: AppColor.whiteColor,
              size: 20,
            ),
          ),
          SizedBox(width: 2.w),

          // Request info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  'New Blood Test Request',
                  style: AppTextStyle.pSemiBold.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.lightGreenConstant,
                  ),
                ),
                SizedBox(height: 1.h),
                AutoTransText(
                  'From: $requesterName',
                  style: AppTextStyle.pMedium.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.textColourDarkBlack(context),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          // Expand/collapse button
          GestureDetector(
            onTap: onToggleExpanded,
            child: Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppColor.lightGreenConstant.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: AppColor.lightGreenConstant,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestDetails(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Blood test info
          _buildDetailRow(
            icon: Icons.bloodtype,
            label: 'Blood Test',
            value: bloodTestInfo,
            context: context,
          ),
          // SizedBox(height: 12.h),
          SizedBox(height: 2.h),
          // Price
          _buildDetailRow(
            icon: Icons.attach_money,
            label: 'Price',
            value: price,
            context: context,
          ),
          SizedBox(height: 2.h),
          // SizedBox(height: 12.h),

          // User location
          _buildDetailRow(
            icon: Icons.location_on,
            label: 'User Location',
            value: userAddress,
            context: context,
          ),
          SizedBox(height: 2.h),

          // Distance info
          _buildDetailRow(
            icon: Icons.navigation,
            label: 'Distance',
            value: '2.5 km away',
            context: context,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required BuildContext context,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColor.lightGreenConstant.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: AppColor.lightGreenConstant,
            size: 18.sp,
          ),
        ),
        SizedBox(width: 30),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoTransText(
                label,
                style: AppTextStyle.pMedium.copyWith(
                  fontSize: 12.sp,
                  color: AppColor.lightGry,
                ),
              ),
              // SizedBox(height: 2.h),
              AutoTransText(
                value,
                style: AppTextStyle.pSemiBold.copyWith(
                  fontSize: 15.sp,
                  color: AppColor.textColourDarkBlack(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          // Reject button
          Expanded(
            child: WideButton(
              text: 'Reject',
              onPressed: isLoading ? () {} : (onReject ?? () {}),
              backgroundColor: AppColor.lightGry,
              textColor: AppColor.whiteColor,
              isLoading: false,
            ),
          ),
          SizedBox(width: 12),

          // Accept button
          Expanded(
            child: WideButton(
              text: 'Accept',
              onPressed: isLoading ? () {} : (onAccept ?? () {}),
              backgroundColor: AppColor.lightGreenConstant,
              textColor: AppColor.whiteColor,
              isLoading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
