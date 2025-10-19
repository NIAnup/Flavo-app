import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/style/text_style.dart';
import '../../core/utils/screen_size/screen_size_ext.dart';
import 'auto_trans_text.dart';

class IncomingRequestCard extends StatelessWidget {
  final String requestId;
  final String requesterName;
  final String bloodTestInfo;
  final String price;
  final String address;
  final double distance;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;
  final bool isLoading;

  const IncomingRequestCard({
    super.key,
    required this.requestId,
    required this.requesterName,
    required this.bloodTestInfo,
    required this.price,
    required this.address,
    required this.distance,
    this.onAccept,
    this.onReject,
    this.isLoading = false,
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
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: AppColor.lightGreenConstant.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          _buildHeader(context),

          // Content
          _buildContent(context),

          // Actions
          _buildActions(context),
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
          // Blood test icon
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.bloodtype,
              color: AppColor.lightGreenConstant,
              size: 20.w,
            ),
          ),

          SizedBox(width: 12.w),

          // Title and distance
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  'New Blood Test Request',
                  style: AppTextStyle.pSemiBold.copyWith(
                    fontSize: 16.sp,
                    color: AppColor.textColourDarkBlack(context),
                  ),
                ),
                SizedBox(height: 4.h),
                AutoTransText(
                  '${distance.toStringAsFixed(1)} km away',
                  style: AppTextStyle.pRegular.copyWith(
                    fontSize: 12.sp,
                    color: AppColor.lightGry,
                  ),
                ),
              ],
            ),
          ),

          // Price
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: AutoTransText(
              price,
              style: AppTextStyle.pBold.copyWith(
                fontSize: 14.sp,
                color: AppColor.lightGreenConstant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Requester info
          _buildInfoRow(
            context,
            icon: Icons.person,
            label: 'Requester',
            value: requesterName,
          ),

          SizedBox(height: 12.h),

          // Blood test info
          _buildInfoRow(
            context,
            icon: Icons.science,
            label: 'Blood Test',
            value: bloodTestInfo,
          ),

          SizedBox(height: 12.h),

          // Address
          _buildInfoRow(
            context,
            icon: Icons.location_on,
            label: 'Address',
            value: address,
            isLocation: true,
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
          width: 24.w,
          height: 24.w,
          decoration: BoxDecoration(
            color: AppColor.lightGreenConstant.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            color: AppColor.lightGreenConstant,
            size: 12.w,
          ),
        ),

        SizedBox(width: 8.w),

        // Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoTransText(
                label,
                style: AppTextStyle.pMedium.copyWith(
                  fontSize: 10.sp,
                  color: AppColor.lightGry,
                ),
              ),
              SizedBox(height: 2.h),
              AutoTransText(
                value,
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 12.sp,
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

  Widget _buildActions(BuildContext context) {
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
          // Reject button
          Expanded(
            child: GestureDetector(
              onTap: isLoading ? null : onReject,
              child: Container(
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColor.lightGry.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColor.lightGry,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: AutoTransText(
                    'Reject',
                    style: AppTextStyle.pSemiBold.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.lightGry,
                    ),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(width: 12.w),

          // Accept button
          Expanded(
            child: GestureDetector(
              onTap: isLoading ? null : onAccept,
              child: Container(
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                AppColor.whiteColor),
                          ),
                        )
                      : AutoTransText(
                          'Accept',
                          style: AppTextStyle.pSemiBold.copyWith(
                            fontSize: 14.sp,
                            color: AppColor.whiteColor,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
