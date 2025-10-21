import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../presentation/components/auto_trans_text.dart';
import '../../../presentation/components/custom_bottom_navigation.dart';
import '../../../presentation/controllers/navigation_controller.dart';
import '../../../presentation/controllers/booking_controller.dart';
import '../../../domain/entities/blood_test_booking_entity.dart';

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Set navigation controller to book tab
    final NavigationController navController = Get.find<NavigationController>();
    navController.setCurrentIndex(1); // Book is index 1

    // Initialize booking controller
    Get.put(BookingController());

    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        elevation: 0,
        title: AutoTransText(
          'Book Blood Test',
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
                  // Header Section
                  // _buildHeaderSection(),

                  // const SizedBox(height: 30),

                  // Quick Book Section
                  _buildQuickBookSection(),

                  const SizedBox(height: 30),

                  // Available Tests Section
                  _buildAvailableTestsSection(),

                  const SizedBox(height: 30),

                  // Recent Bookings Section
                  _buildRecentBookingsSection(),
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

  Widget _buildQuickBookSection() {
    final BookingController bookingController = Get.find<BookingController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Quick Book',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        Obx(() {
          final pendingBookings = bookingController.getPendingBookings();

          if (pendingBookings.isEmpty) {
            return _buildNoBookingsCard();
          }

          return Column(
            children: pendingBookings
                .map((booking) => _buildBookingCard(booking, bookingController))
                .toList(),
          );
        }),
      ],
    );
  }

  Widget _buildAvailableTestsSection() {
    // final BookingController bookingController = Get.find<BookingController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Accepted Tests',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        // Obx(() {
        //   final acceptedBookings =
        Obx(() {
          final bookingController = Get.find<BookingController>();
          final acceptedBookings =
              bookingController.getBookingsByStatus(TestStatus.accepted);

          if (acceptedBookings.isEmpty) {
            return _buildNoAcceptedTestsCard();
          }

          return Column(
            children: acceptedBookings
                .map((booking) =>
                    _buildAcceptedTestCard(booking, bookingController))
                .toList(),
          );
        }),
      ],
    );
  }

  Widget _buildRecentBookingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Recent Bookings',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 18,
            color: AppColor.blackTextColor,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColor.lightWHIT,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColor.lightGry.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Icon(
                Icons.history,
                color: AppColor.lightGry,
                size: 48,
              ),
              const SizedBox(height: 12),
              AutoTransText(
                'No recent bookings',
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 16,
                  color: AppColor.lightGry,
                ),
              ),
              const SizedBox(height: 4),
              AutoTransText(
                'Your booking history will appear here',
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 12,
                  color: AppColor.lightGry,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNoBookingsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.lightGry.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.bloodtype,
            color: AppColor.lightGry,
            size: 48,
          ),
          const SizedBox(height: 12),
          AutoTransText(
            'No pending bookings',
            style: AppTextStyle.pBold.copyWith(
              fontSize: 16,
              color: AppColor.lightGry,
            ),
          ),
          const SizedBox(height: 4),
          AutoTransText(
            'New test requests will appear here',
            style: AppTextStyle.pRegular.copyWith(
              fontSize: 12,
              color: AppColor.lightGry,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard(dynamic booking, BookingController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.lightGreenConstant.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.bloodtype,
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
                      booking.testName,
                      style: AppTextStyle.pBold.copyWith(
                        fontSize: 16,
                        color: AppColor.blackTextColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    AutoTransText(
                      'Patient: ${booking.userName}',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 14,
                        color: AppColor.lightGry,
                      ),
                    ),
                    const SizedBox(height: 2),
                    AutoTransText(
                      'Scheduled: ${_formatDateTime(booking.scheduledDate)}',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 12,
                        color: AppColor.lightGry,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.orangeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AutoTransText(
                  'Pending',
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 10,
                    color: AppColor.orangeColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => controller.acceptTest(booking.id),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.lightGreenConstant,
                    foregroundColor: AppColor.whiteColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: AutoTransText(
                    'Accept',
                    style: AppTextStyle.pBold.copyWith(fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => controller.rejectTest(booking.id),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.redColor,
                    foregroundColor: AppColor.whiteColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: AutoTransText(
                    'Reject',
                    style: AppTextStyle.pBold.copyWith(fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: AutoTransText(
              '$label:',
              style: AppTextStyle.pRegular.copyWith(
                fontSize: 12,
                color: AppColor.lightGry,
              ),
            ),
          ),
          Expanded(
            child: AutoTransText(
              value,
              style: AppTextStyle.pRegular.copyWith(
                fontSize: 12,
                color: AppColor.blackTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildNoAcceptedTestsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.lightGry.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.check_circle_outline,
            color: AppColor.lightGry,
            size: 48,
          ),
          const SizedBox(height: 12),
          AutoTransText(
            'No Accepted Tests',
            style: AppTextStyle.pBold.copyWith(
              fontSize: 16,
              color: AppColor.lightGry,
            ),
          ),
          const SizedBox(height: 4),
          AutoTransText(
            'You haven\'t accepted any test requests yet',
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

  Widget _buildAcceptedTestCard(dynamic booking, BookingController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.lightGry.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.bloodtype,
                color: AppColor.lightGreenConstant,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AutoTransText(
                  booking.testName ?? 'Blood Test',
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 16,
                    color: AppColor.blackTextColor,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AutoTransText(
                  'Accepted',
                  style: AppTextStyle.pSemiBold.copyWith(
                    fontSize: 12,
                    color: AppColor.lightGreenConstant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildDetailRow('Patient', booking.userName ?? 'N/A'),
          _buildDetailRow('Phone', booking.userPhone ?? 'N/A'),
          _buildDetailRow('Address', booking.userAddress ?? 'N/A'),
          _buildDetailRow(
              'Date', _formatDateTime(booking.testDate ?? DateTime.now())),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () =>
                      _showAcceptedTestDetails(booking, controller),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.lightGreenConstant,
                    foregroundColor: AppColor.whiteColor,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: AutoTransText(
                    'View Details',
                    style: AppTextStyle.pSemiBold.copyWith(fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => controller.reachPatient(booking.id),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColor.lightGreenConstant,
                    side: BorderSide(color: AppColor.lightGreenConstant),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: AutoTransText(
                    'Mark Reached',
                    style: AppTextStyle.pSemiBold.copyWith(fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAcceptedTestDetails(dynamic booking, BookingController controller) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.bloodtype,
                    color: AppColor.lightGreenConstant,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: AutoTransText(
                      booking.testName,
                      style: AppTextStyle.pBold.copyWith(fontSize: 18),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // User Details Section
              _buildDetailsSection(
                'Patient Details',
                Icons.person,
                [
                  _buildDetailRow('Name', booking.userName),
                  _buildDetailRow('Phone', booking.userPhone),
                  _buildDetailRow('Address', booking.userAddress),
                ],
                () => _showUserDetailsDialog(booking, controller),
              ),

              const SizedBox(height: 16),

              // Lab Details Section
              _buildDetailsSection(
                'Laboratory Details',
                Icons.local_hospital,
                [
                  _buildDetailRow('Name', booking.labName),
                  _buildDetailRow('Phone', booking.labPhone),
                  _buildDetailRow('Address', booking.labAddress),
                ],
                () => _showLabDetailsDialog(booking, controller),
              ),

              const SizedBox(height: 24),

              // Action Buttons
              Obx(() {
                final canReach = controller.canReachPatient(booking.id);
                final distance = controller.getDistanceToPatient(booking.id);

                return Column(
                  children: [
                    // Location status
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: canReach
                            ? AppColor.lightGreenConstant.withOpacity(0.1)
                            : AppColor.orangeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: canReach
                              ? AppColor.lightGreenConstant.withOpacity(0.3)
                              : AppColor.orangeColor.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            canReach ? Icons.location_on : Icons.location_off,
                            color: canReach
                                ? AppColor.lightGreenConstant
                                : AppColor.orangeColor,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: AutoTransText(
                              canReach
                                  ? 'You are at the patient location'
                                  : 'Distance to patient: $distance',
                              style: AppTextStyle.pRegular.copyWith(
                                fontSize: 12,
                                color: canReach
                                    ? AppColor.lightGreenConstant
                                    : AppColor.orangeColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: canReach
                                ? () {
                                    Get.back();
                                    controller.reachPatient(booking.id);
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: canReach
                                  ? AppColor.lightGreenConstant
                                  : AppColor.lightGry,
                              foregroundColor: AppColor.whiteColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: AutoTransText(
                              canReach ? 'Reach Patient' : 'Not at Location',
                              style: AppTextStyle.pBold.copyWith(fontSize: 14),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Get.back();
                              _showOTPDialog(booking, controller);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.orangeColor,
                              foregroundColor: AppColor.whiteColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: AutoTransText(
                              'Work Complete',
                              style: AppTextStyle.pBold.copyWith(fontSize: 14),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Update location button
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            controller.updateLocationAndReachStatus(),
                        icon: const Icon(Icons.refresh),
                        label: const AutoTransText('Update Location'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColor.lightGreenConstant,
                          side: BorderSide(color: AppColor.lightGreenConstant),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsSection(
      String title, IconData icon, List<Widget> details, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColor.lightWHIT,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColor.lightGry.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColor.lightGreenConstant, size: 20),
                const SizedBox(width: 8),
                AutoTransText(
                  title,
                  style: AppTextStyle.pBold.copyWith(fontSize: 16),
                ),
                const Spacer(),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColor.lightGry,
                  size: 16,
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...details,
          ],
        ),
      ),
    );
  }

  void _showUserDetailsDialog(dynamic booking, BookingController controller) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.person,
                    color: AppColor.lightGreenConstant,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  AutoTransText(
                    'Patient Details',
                    style: AppTextStyle.pBold.copyWith(fontSize: 18),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildDetailRow('Name', booking.userName),
              _buildDetailRow('Phone', booking.userPhone),
              _buildDetailRow('Address', booking.userAddress),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => controller.openMaps(
                        booking.userLatitude ?? 0.0,
                        booking.userLongitude ?? 0.0,
                        booking.userAddress,
                      ),
                      icon: const Icon(Icons.map),
                      label: const AutoTransText('Navigate'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColor.lightGreenConstant,
                        side: BorderSide(color: AppColor.lightGreenConstant),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => controller.makeCall(booking.userPhone),
                      icon: const Icon(Icons.phone),
                      label: const AutoTransText('Call'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.lightGreenConstant,
                        foregroundColor: AppColor.whiteColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLabDetailsDialog(dynamic booking, BookingController controller) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.local_hospital,
                    color: AppColor.lightGreenConstant,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  AutoTransText(
                    'Laboratory Details',
                    style: AppTextStyle.pBold.copyWith(fontSize: 18),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildDetailRow('Name', booking.labName),
              _buildDetailRow('Phone', booking.labPhone),
              _buildDetailRow('Address', booking.labAddress),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => controller.openMaps(
                        booking.labLatitude ?? 0.0,
                        booking.labLongitude ?? 0.0,
                        booking.labAddress,
                      ),
                      icon: const Icon(Icons.map),
                      label: const AutoTransText('Navigate'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColor.lightGreenConstant,
                        side: BorderSide(color: AppColor.lightGreenConstant),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => controller.makeCall(booking.labPhone),
                      icon: const Icon(Icons.phone),
                      label: const AutoTransText('Call'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.lightGreenConstant,
                        foregroundColor: AppColor.whiteColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showOTPDialog(dynamic booking, BookingController controller) {
    final TextEditingController otpController = TextEditingController();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.security,
                color: AppColor.lightGreenConstant,
                size: 48,
              ),
              const SizedBox(height: 16),
              AutoTransText(
                'Enter OTP',
                style: AppTextStyle.pBold.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 8),
              AutoTransText(
                'Please enter the OTP sent to the laboratory',
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 14,
                  color: AppColor.lightGry,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter OTP',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const AutoTransText('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (otpController.text.isNotEmpty) {
                          Get.back();
                          controller.completeWork(
                              booking.id, otpController.text);
                        } else {
                          Get.snackbar(
                            'Error',
                            'Please enter OTP',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.lightGreenConstant,
                        foregroundColor: AppColor.whiteColor,
                      ),
                      child: const AutoTransText('Complete'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
