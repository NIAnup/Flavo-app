import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:myapp/core/utils/screen_size/device.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/services/audio_service.dart';
import '../../../presentation/controllers/map_controller.dart';
import '../../../presentation/components/auto_trans_text.dart';

class RequestBottomSheet extends StatefulWidget {
  const RequestBottomSheet({super.key});

  @override
  State<RequestBottomSheet> createState() => _RequestBottomSheetState();
}

class _RequestBottomSheetState extends State<RequestBottomSheet>
    with TickerProviderStateMixin {
  final MapController _mapController = Get.find<MapController>();
  final AudioService _audioService = Get.find<AudioService>();
  late AnimationController _slideController;
  late AnimationController _pulseController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _playNotificationSound();
    _ensureLocationAvailable();
    try {
      Device.init(context);
    } catch (e) {}
  }

  /// Ensure location is available for display
  Future<void> _ensureLocationAvailable() async {
    try {
      print('Ensuring location is available for bottom sheet...');
      await _mapController.ensureLocationAvailable();

      // Force refresh location if not available
      if (_mapController.currentLocation == null) {
        print('Location still not available, forcing refresh...');
        await _mapController.refreshCurrentLocation();
      }

      print('Location status: ${_mapController.currentLocation}');
      print('Location address: ${_mapController.currentLocationAddress}');
    } catch (e) {
      print('Error ensuring location availability: $e');
    }
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _slideController.forward();
    _pulseController.repeat(reverse: true);
  }

  void _playNotificationSound() {
    // Play notification sound
    _audioService.playNotificationSound();
    HapticFeedback.mediumImpact();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      print(
          'RequestBottomSheet build - hasIncomingRequest: ${_mapController.hasIncomingRequest}');
      print(
          'RequestBottomSheet build - incomingRequest: ${_mapController.incomingRequest}');
      print(
          'RequestBottomSheet build - currentLocation: ${_mapController.currentLocation}');
      print(
          'RequestBottomSheet build - currentLocationAddress: ${_mapController.currentLocationAddress}');

      if (!_mapController.hasIncomingRequest ||
          _mapController.incomingRequest == null) {
        print(
            'RequestBottomSheet: No incoming request, returning SizedBox.shrink()');
        return const SizedBox.shrink();
      }

      final request = _mapController.incomingRequest!;
      print('RequestBottomSheet: Building with request data: $request');

      return SlideTransition(
        position: _slideAnimation,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColor.whiteColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: AppColor.lightGry,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Header with close button
              _buildHeaderWithClose(),

              const SizedBox(height: 16),

              // Request Details
              _buildRequestDetails(request),

              const SizedBox(height: 20),

              // Action Buttons
              _buildActionButtons(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildHeaderWithClose() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _pulseAnimation.value,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColor.lightGreenConstant,
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 12),
          AutoTransText(
            'New Blood Test Request',
            style: AppTextStyle.pBold.copyWith(
              fontSize: 18,
              color: AppColor.blackTextColor,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              AutoTransText(
                'Now',
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 14,
                  color: AppColor.lightGry,
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColor.lightGry.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: AppColor.lightGry,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRequestDetails(Map<String, dynamic> request) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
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
        children: [
          // User Info
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  color: AppColor.whiteColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoTransText(
                      request['userName'] ?? 'Unknown User',
                      style: AppTextStyle.pBold.copyWith(
                        fontSize: 16,
                        color: AppColor.blackTextColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    AutoTransText(
                      'Blood Test Request',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 14,
                        color: AppColor.lightGry,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: AutoTransText(
                  request['price'] ?? '₹500',
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 14,
                    color: AppColor.whiteColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Blood Test Type
          _buildInfoRow(
            Icons.bloodtype,
            'Blood Test Type',
            request['bloodTestInfo'] ?? 'Complete Blood Count (CBC)',
          ),

          const SizedBox(height: 12),

          // User Location
          _buildInfoRow(
            Icons.location_on,
            'User Location',
            request['userLocation']?['address'] ?? 'Location not available',
          ),

          const SizedBox(height: 12),

          // Driver Location
          _buildDriverLocationRow(),

          const SizedBox(height: 8),

          // Driver Coordinates
          _buildCoordinateRow(),

          const SizedBox(height: 12),

          // Distance to User
          _buildInfoRow(
            Icons.straighten,
            'Distance to User',
            _mapController.getFormattedDistance(),
          ),

          const SizedBox(height: 12),

          // Laboratory Information
          _buildLaboratoryInfo(request),

          const SizedBox(height: 12),

          // Distance to Laboratory
          _buildInfoRow(
            Icons.local_hospital,
            'Distance to Lab',
            _mapController.getFormattedLaboratoryDistance(),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppColor.lightGreenConstant,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoTransText(
                label,
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 12,
                  color: AppColor.lightGry,
                ),
              ),
              const SizedBox(height: 2),
              AutoTransText(
                value,
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 14,
                  color: AppColor.blackTextColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLaboratoryInfo(Map<String, dynamic> request) {
    print('Building laboratory info for request: $request');
    final labLocation = request['laboratoryLocation'];
    print('Laboratory location data: $labLocation');

    if (labLocation == null) {
      print('No laboratory location found in request');
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColor.lightWHIT,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColor.orangeColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.local_hospital,
              color: AppColor.orangeColor,
              size: 20,
            ),
            const SizedBox(width: 8),
            AutoTransText(
              'Laboratory information not available',
              style: AppTextStyle.pRegular.copyWith(
                fontSize: 12,
                color: AppColor.orangeColor,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColor.lightWHIT,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColor.lightGreenConstant.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_hospital,
                color: AppColor.lightGreenConstant,
                size: 20,
              ),
              const SizedBox(width: 8),
              AutoTransText(
                'Laboratory Information',
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 14,
                  color: AppColor.blackTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          AutoTransText(
            labLocation['name'] ?? 'Laboratory Name',
            style: AppTextStyle.pBold.copyWith(
              fontSize: 13,
              color: AppColor.blackTextColor,
            ),
          ),
          const SizedBox(height: 4),
          AutoTransText(
            labLocation['address'] ?? 'Laboratory Address',
            style: AppTextStyle.pRegular.copyWith(
              fontSize: 12,
              color: AppColor.lightGry,
            ),
          ),
          if (labLocation['phone'] != null) ...[
            const SizedBox(height: 4),
            AutoTransText(
              'Phone: ${labLocation['phone']}',
              style: AppTextStyle.pRegular.copyWith(
                fontSize: 12,
                color: AppColor.lightGry,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDriverLocationRow() {
    return Obx(() {
      return Row(
        children: [
          Icon(
            Icons.my_location,
            color: AppColor.lightGreenConstant,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  'Your Location',
                  style: AppTextStyle.pRegular.copyWith(
                    fontSize: 12,
                    color: AppColor.lightGry,
                  ),
                ),
                const SizedBox(height: 2),
                AutoTransText(
                  _mapController.currentLocationAddress,
                  style: AppTextStyle.pBold.copyWith(
                    fontSize: 14,
                    color: AppColor.blackTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildCoordinateRow() {
    return Obx(() {
      return Row(
        children: [
          Icon(
            Icons.gps_fixed,
            color: AppColor.lightGreenConstant,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoTransText(
                  'Your Coordinates',
                  style: AppTextStyle.pRegular.copyWith(
                    fontSize: 12,
                    color: AppColor.lightGry,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Expanded(
                      child: AutoTransText(
                        _mapController.currentLocationFormatted,
                        style: AppTextStyle.pBold.copyWith(
                          fontSize: 13,
                          color: AppColor.blackTextColor,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        _copyCoordinatesToClipboard();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColor.lightGreenConstant.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          Icons.copy,
                          color: AppColor.lightGreenConstant,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  void _copyCoordinatesToClipboard() {
    final coordinates = _mapController.currentLocationFormatted;
    if (coordinates != 'Getting location...' &&
        coordinates != 'Location not available') {
      Clipboard.setData(ClipboardData(text: coordinates));
      Get.snackbar(
        'Coordinates Copied',
        'Latitude and longitude copied to clipboard',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.lightGreenConstant,
        colorText: AppColor.whiteColor,
        duration: const Duration(seconds: 2),
        icon: const Icon(
          Icons.check,
          color: AppColor.whiteColor,
        ),
      );
    } else {
      Get.snackbar(
        'Location Not Available',
        'Please wait for location to be available',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.orangeColor,
        colorText: AppColor.whiteColor,
        duration: const Duration(seconds: 2),
        icon: const Icon(
          Icons.location_off,
          color: AppColor.whiteColor,
        ),
      );
    }
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Reject Button
          Expanded(
            child: GestureDetector(
              onTap: () {
                _mapController.rejectRequest();
                Navigator.of(context).pop();
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: AppColor.lightGry,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.close,
                      color: AppColor.whiteColor,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    AutoTransText(
                      'Reject',
                      style: AppTextStyle.pBold.copyWith(
                        fontSize: 16,
                        color: AppColor.whiteColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Accept Button
          Expanded(
            child: GestureDetector(
              onTap: () {
                _mapController.acceptRequest();
                Navigator.of(context).pop();
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.lightGreenConstant.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.check,
                      color: AppColor.whiteColor,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    AutoTransText(
                      'Accept',
                      style: AppTextStyle.pBold.copyWith(
                        fontSize: 16,
                        color: AppColor.whiteColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
