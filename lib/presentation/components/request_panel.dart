import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/style/text_style.dart';
import '../../core/utils/screen_size/screen_size_ext.dart';
import 'auto_trans_text.dart';
import 'wide_button.dart';

class RequestPanel extends StatelessWidget {
  final String price;
  final String bloodTestInfo;
  final String requesterName;
  final String userLocation;
  final VoidCallback? onRequestPressed;
  final bool isLoading;
  final bool isExpanded;
  final VoidCallback? onToggleExpanded;

  const RequestPanel({
    super.key,
    required this.price,
    required this.bloodTestInfo,
    required this.requesterName,
    required this.userLocation,
    this.onRequestPressed,
    this.isLoading = false,
    this.isExpanded = false,
    this.onToggleExpanded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      constraints: BoxConstraints(
        minWidth: 200.w,
        maxWidth: double.infinity,
      ),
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
          // Header with toggle button
          _buildHeader(context),

          // Content
          if (isExpanded) _buildContent(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Blood test icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColor.lightGreenConstant.withOpacity(0.1),
                  AppColor.lightGreenConstant.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColor.lightGreenConstant.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Icon(
              Icons.bloodtype,
              color: AppColor.lightGreenConstant,
              size: 20,
            ),
          ),

          SizedBox(width: 8.w),

          // Title and price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AutoTransText(
                  'Blood Test',
                  style: AppTextStyle.pSemiBold.copyWith(
                    fontSize: 16.sp,
                    color: AppColor.blackColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10),
                AutoTransText(
                  price,
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.lightGreenConstant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Toggle button
          if (onToggleExpanded != null)
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: AppColor.lightGreenConstant.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: onToggleExpanded,
                icon: Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColor.lightGreenConstant,
                  size: 18,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Divider
          Container(
            height: 1,
            color: AppColor.lightGrey,
            margin: EdgeInsets.symmetric(vertical: 6.h),
          ),

          // Blood test info
          _buildInfoRow(
            context,
            icon: Icons.science,
            label: 'Blood Test',
            value: bloodTestInfo,
          ),

          SizedBox(height: 12.h),

          // Requester name
          _buildInfoRow(
            context,
            icon: Icons.person,
            label: 'Requester',
            value: requesterName,
          ),

          SizedBox(height: 12.h),

          // Location
          _buildInfoRow(
            context,
            icon: Icons.location_on,
            label: 'Location',
            value: userLocation,
            isLocation: true,
          ),

          SizedBox(height: 20.h),

          // Request button
          WideButton(
            onPressed: isLoading ? () {} : (onRequestPressed ?? () {}),
            text: 'Create Request',
            isLoading: isLoading,
            icon: Icons.add_circle_outline,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    bool isLocation = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon
        Container(
          width: 32.w,
          height: 32.w,
          decoration: BoxDecoration(
            color: AppColor.lightGreenConstant.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            color: AppColor.lightGreenConstant,
            size: 16.w,
          ),
        ),

        SizedBox(width: 12.w),

        // Content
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
              SizedBox(height: 4.h),
              AutoTransText(
                value,
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 14.sp,
                  color: AppColor.textColourDarkBlack(context),
                ),
                maxLines: isLocation ? 2 : 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Compact version of request panel
class CompactRequestPanel extends StatelessWidget {
  final String price;
  final String bloodTestInfo;
  final VoidCallback? onRequestPressed;
  final bool isLoading;

  const CompactRequestPanel({
    super.key,
    required this.price,
    required this.bloodTestInfo,
    this.onRequestPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12.w),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 28.w,
            height: 28.w,
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.bloodtype,
              color: AppColor.lightGreenConstant,
              size: 14.w,
            ),
          ),

          SizedBox(width: 8.w),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  bloodTestInfo,
                  style: AppTextStyle.pSemiBold.copyWith(
                    fontSize: 12.sp,
                    color: AppColor.textColourDarkBlack(context),
                  ),
                ),
                SizedBox(height: 2.h),
                AutoTransText(
                  price,
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.lightGreenConstant,
                  ),
                ),
              ],
            ),
          ),

          // Request button
          SizedBox(
            width: 80.w,
            child: WideButton(
              onPressed: isLoading ? () {} : (onRequestPressed ?? () {}),
              text: 'Request',
              isLoading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
