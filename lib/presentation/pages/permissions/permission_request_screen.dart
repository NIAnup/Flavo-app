import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/services/permission_service.dart';
import '../../../presentation/components/auto_trans_text.dart';

class PermissionRequestScreen extends StatefulWidget {
  const PermissionRequestScreen({super.key});

  @override
  State<PermissionRequestScreen> createState() =>
      _PermissionRequestScreenState();
}

class _PermissionRequestScreenState extends State<PermissionRequestScreen>
    with WidgetsBindingObserver {
  final PermissionService _permissionService = Get.find<PermissionService>();

  bool _isLoading = false;
  int _currentStep = 0;

  final List<PermissionStep> _permissionSteps = [
    PermissionStep(
      title: 'Location Access',
      description:
          'We need your location to show your position on the map and provide accurate driver services.',
      icon: Icons.location_on,
      color: AppColor.lightGreenConstant,
      permissionType: 'location',
    ),
    PermissionStep(
      title: 'Notifications',
      description:
          'We need to send you notifications about new blood test requests and important updates.',
      icon: Icons.notifications,
      color: AppColor.orangeColor,
      permissionType: 'notification',
    ),
    PermissionStep(
      title: 'Audio Access',
      description:
          'We need audio access to play notification sounds for incoming requests.',
      icon: Icons.volume_up,
      color: AppColor.blueColor,
      permissionType: 'audio',
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkCurrentPermissions();
    _setupPermissionListeners();
  }

  void _setupPermissionListeners() {
    // Listen for permission changes and auto-hide when all granted
    ever(_permissionService.locationPermissionGrantedRx, (bool granted) {
      _checkAndHideIfAllGranted();
    });
    ever(_permissionService.notificationPermissionGrantedRx, (bool granted) {
      _checkAndHideIfAllGranted();
    });
    ever(_permissionService.audioPermissionGrantedRx, (bool granted) {
      _checkAndHideIfAllGranted();
    });
  }

  void _checkAndHideIfAllGranted() {
    if (_permissionService.allCriticalPermissionsGranted) {
      print('All permissions granted, hiding permission screen');
      Get.back();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // Refresh permissions when user returns from settings
      print('App resumed, checking permissions...');
      _checkAllPermissionsGranted();
    }
  }

  Future<void> _checkCurrentPermissions() async {
    await _permissionService.refreshPermissions();

    print('Checking current permissions:');
    print('Location: ${_permissionService.locationPermissionGranted}');
    print('Notification: ${_permissionService.notificationPermissionGranted}');
    print('Audio: ${_permissionService.audioPermissionGranted}');

    // Find the first denied permission
    for (int i = 0; i < _permissionSteps.length; i++) {
      final step = _permissionSteps[i];
      bool isGranted = false;

      switch (step.permissionType) {
        case 'location':
          isGranted = _permissionService.locationPermissionGranted;
          break;
        case 'notification':
          isGranted = _permissionService.notificationPermissionGranted;
          break;
        case 'audio':
          isGranted = _permissionService.audioPermissionGranted;
          break;
      }

      print('Step $i (${step.permissionType}): $isGranted');

      if (!isGranted) {
        setState(() {
          _currentStep = i;
        });
        print('Setting current step to: $i');
        break;
      }
    }
  }

  Future<void> _requestCurrentPermission() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    final currentStep = _permissionSteps[_currentStep];
    print('Requesting permission: ${currentStep.permissionType}');

    // Request the permission directly
    bool success = false;
    switch (currentStep.permissionType) {
      case 'location':
        final status = await _permissionService.requestLocationPermission();
        success = status == PermissionStatus.granted;
        print('Location permission status: $status');
        break;
      case 'notification':
        final status = await _permissionService.requestNotificationPermission();
        success = status == PermissionStatus.granted;
        print('Notification permission status: $status');
        break;
      case 'audio':
        final status = await _permissionService.requestAudioPermission();
        success = status == PermissionStatus.granted;
        print('Audio permission status: $status');
        break;
    }

    // Refresh permission status
    await _permissionService.refreshPermissions();

    setState(() {
      _isLoading = false;
    });

    // Use a small delay to ensure state is updated before showing UI
    await Future.delayed(const Duration(milliseconds: 100));

    if (success) {
      // Check if all permissions are now granted
      await _checkAllPermissionsGranted();
    } else {
      // Show error message with snackbar and option to open settings
      Get.snackbar(
        'Permission Required',
        'Please grant ${currentStep.title} permission to continue. Tap to open settings.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.orangeColor,
        colorText: AppColor.whiteColor,
        duration: const Duration(seconds: 5),
        mainButton: TextButton(
          onPressed: () {
            Get.closeCurrentSnackbar();
            openAppSettings();
          },
          child: const AutoTransText(
            'Open Settings',
            style: TextStyle(color: AppColor.whiteColor),
          ),
        ),
      );
    }
  }

  Future<void> _checkAllPermissionsGranted() async {
    // Refresh permissions to get latest status
    await _permissionService.refreshPermissions();

    // Check if all critical permissions are granted
    bool allGranted = _permissionService.allCriticalPermissionsGranted;

    print('All permissions granted: $allGranted');
    print('Location: ${_permissionService.locationPermissionGranted}');
    print('Notification: ${_permissionService.notificationPermissionGranted}');
    print('Audio: ${_permissionService.audioPermissionGranted}');

    if (allGranted) {
      // All permissions granted, navigate back
      _onAllPermissionsGranted();
    } else {
      // Move to next step or stay on current step
      if (_currentStep < _permissionSteps.length - 1) {
        setState(() {
          _currentStep++;
        });
      }
    }
  }

  void _onAllPermissionsGranted() {
    // Use a delay to avoid Navigator lock issues
    Future.delayed(const Duration(milliseconds: 200), () {
      Get.snackbar(
        'Permissions Granted',
        'All required permissions have been granted. You can now use the app.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColor.lightGreenConstant,
        colorText: AppColor.whiteColor,
        duration: const Duration(seconds: 2),
      );

      // Navigate back after showing success message
      Future.delayed(const Duration(seconds: 2), () {
        Get.back();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check if all permissions are granted - if so, hide the screen
    if (_permissionService.allCriticalPermissionsGranted) {
      return const SizedBox.shrink(); // Hide the screen completely
    }

    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColor.whiteColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColor.blackColor),
          onPressed: () => Get.back(),
        ),
        title: const AutoTransText(
          'Permissions Required',
          style: TextStyle(
            color: AppColor.blackColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          _buildProgressIndicator(),

          // Current permission step
          Expanded(
            child: _buildCurrentStep(),
          ),

          // Action buttons
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: List.generate(_permissionSteps.length, (index) {
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(
                    right: index < _permissionSteps.length - 1 ? 8 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: index <= _currentStep
                        ? AppColor.lightGreenConstant
                        : AppColor.grey,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          AutoTransText(
            'Step ${_currentStep + 1} of ${_permissionSteps.length}',
            style: const TextStyle(
              color: AppColor.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep() {
    final currentStep = _permissionSteps[_currentStep];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: currentStep.color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              currentStep.icon,
              size: 60,
              color: currentStep.color,
            ),
          ),

          const SizedBox(height: 32),

          // Title
          AutoTransText(
            currentStep.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColor.blackColor,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          // Description
          AutoTransText(
            currentStep.description,
            style: const TextStyle(
              fontSize: 16,
              color: AppColor.grey,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 32),

          // Permission status
          _buildPermissionStatus(currentStep),
        ],
      ),
    );
  }

  Widget _buildPermissionStatus(PermissionStep step) {
    bool isGranted = false;

    switch (step.permissionType) {
      case 'location':
        isGranted = _permissionService.locationPermissionGranted;
        break;
      case 'notification':
        isGranted = _permissionService.notificationPermissionGranted;
        break;
      case 'audio':
        isGranted = _permissionService.audioPermissionGranted;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isGranted
            ? AppColor.lightGreenConstant.withOpacity(0.1)
            : AppColor.orangeColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isGranted ? AppColor.lightGreenConstant : AppColor.orangeColor,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isGranted ? Icons.check_circle : Icons.warning,
            color:
                isGranted ? AppColor.lightGreenConstant : AppColor.orangeColor,
            size: 20,
          ),
          const SizedBox(width: 8),
          AutoTransText(
            isGranted ? 'Permission Granted' : 'Permission Required',
            style: TextStyle(
              color: isGranted
                  ? AppColor.lightGreenConstant
                  : AppColor.orangeColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Grant permission button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _requestCurrentPermission,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.lightGreenConstant,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: AppColor.whiteColor,
                        strokeWidth: 2,
                      ),
                    )
                  : const AutoTransText(
                      'Grant Permission',
                      style: TextStyle(
                        color: AppColor.whiteColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),

          const SizedBox(height: 12),

          // Retry button (for when permission is denied)
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: _isLoading ? null : _requestCurrentPermission,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColor.orangeColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const AutoTransText(
                'Try Again',
                style: TextStyle(
                  color: AppColor.orangeColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Check permissions button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: _isLoading ? null : _checkAllPermissionsGranted,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColor.blueColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const AutoTransText(
                'Check Permissions',
                style: TextStyle(
                  color: AppColor.blueColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PermissionStep {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String permissionType;

  PermissionStep({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.permissionType,
  });
}
