import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/services/blood_request_service.dart';

class BloodRequestPopup extends StatelessWidget {
  final Map<String, dynamic> requestData;

  const BloodRequestPopup({super.key, required this.requestData});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.bloodtype,
                    color: Colors.red.shade600,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Blood Request',
                          style: AppTextStyle.pBold.copyWith(
                            fontSize: 18,
                            color: Colors.red.shade600,
                          ),
                        ),
                        Text(
                          '${requestData['urgency']} - ${requestData['bloodType']}',
                          style: AppTextStyle.pRegular.copyWith(
                            fontSize: 14,
                            color: Colors.red.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildInfoRow('Patient', requestData['patientName']),
                  _buildInfoRow('Location', requestData['location']),
                  _buildInfoRow('Blood Type', requestData['bloodType']),
                  _buildInfoRow('Urgency', requestData['urgency']),
                  _buildInfoRow('Phone', requestData['phone']),
                ],
              ),
            ),
            
            // Action buttons
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        _handleAcceptRequest();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'ACCEPT',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        _handleRejectRequest();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'REJECT',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: AppTextStyle.pBold.copyWith(
                fontSize: 14,
                color: AppColor.lightGry,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyle.pRegular.copyWith(
                fontSize: 14,
                color: AppColor.blackTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleAcceptRequest() {
    final bloodRequestService = Get.find<BloodRequestService>();
    bloodRequestService.acceptBloodRequest(requestData['id']);
  }

  void _handleRejectRequest() {
    final bloodRequestService = Get.find<BloodRequestService>();
    bloodRequestService.rejectBloodRequest(requestData['id']);
  }
}
