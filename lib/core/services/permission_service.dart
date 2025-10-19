import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService extends GetxService {
  static PermissionService get to => Get.find<PermissionService>();

  // Permission status observables
  final RxBool _locationPermissionGranted = false.obs;
  final RxBool _audioPermissionGranted = false.obs;
  final RxBool _notificationPermissionGranted = false.obs;
  final RxBool _storagePermissionGranted = false.obs;
  final RxBool _cameraPermissionGranted = false.obs;

  // Public access to observables for reactive programming
  RxBool get locationPermissionGrantedRx => _locationPermissionGranted;
  RxBool get audioPermissionGrantedRx => _audioPermissionGranted;
  RxBool get notificationPermissionGrantedRx => _notificationPermissionGranted;

  // Getters
  bool get locationPermissionGranted => _locationPermissionGranted.value;
  bool get audioPermissionGranted => _audioPermissionGranted.value;
  bool get notificationPermissionGranted =>
      _notificationPermissionGranted.value;
  bool get storagePermissionGranted => _storagePermissionGranted.value;
  bool get cameraPermissionGranted => _cameraPermissionGranted.value;

  // Check if all critical permissions are granted
  bool get allCriticalPermissionsGranted =>
      locationPermissionGranted &&
      audioPermissionGranted &&
      notificationPermissionGranted;

  @override
  void onInit() {
    super.onInit();
    _checkAllPermissions();
  }

  /// Check all permissions status
  Future<void> _checkAllPermissions() async {
    _locationPermissionGranted.value = await _checkLocationPermission();
    _audioPermissionGranted.value = await _checkAudioPermission();
    _notificationPermissionGranted.value = await _checkNotificationPermission();
    _storagePermissionGranted.value = await _checkStoragePermission();
    _cameraPermissionGranted.value = await _checkCameraPermission();
  }

  /// Check location permission
  Future<bool> _checkLocationPermission() async {
    final status = await Permission.location.status;
    return status == PermissionStatus.granted;
  }

  /// Check audio permission
  Future<bool> _checkAudioPermission() async {
    final status = await Permission.microphone.status;
    return status == PermissionStatus.granted;
  }

  /// Check notification permission
  Future<bool> _checkNotificationPermission() async {
    final status = await Permission.notification.status;
    return status == PermissionStatus.granted;
  }

  /// Check storage permission
  Future<bool> _checkStoragePermission() async {
    final status = await Permission.storage.status;
    return status == PermissionStatus.granted;
  }

  /// Check camera permission
  Future<bool> _checkCameraPermission() async {
    final status = await Permission.camera.status;
    return status == PermissionStatus.granted;
  }

  /// Request location permission
  Future<PermissionStatus> requestLocationPermission() async {
    // Request location permission (this covers both fine and coarse)
    final status = await Permission.location.request();
    _locationPermissionGranted.value = status == PermissionStatus.granted;

    print('Location permission requested: $status');

    // If location is granted, also request background location if needed
    if (status == PermissionStatus.granted) {
      // Check if we need background location permission
      final backgroundStatus = await Permission.locationAlways.status;
      if (backgroundStatus != PermissionStatus.granted) {
        print('Requesting background location permission');
        await Permission.locationAlways.request();
      }
    }

    return status;
  }

  /// Request audio permission
  Future<PermissionStatus> requestAudioPermission() async {
    final status = await Permission.microphone.request();
    _audioPermissionGranted.value = status == PermissionStatus.granted;
    return status;
  }

  /// Request notification permission
  Future<PermissionStatus> requestNotificationPermission() async {
    final status = await Permission.notification.request();
    _notificationPermissionGranted.value = status == PermissionStatus.granted;
    return status;
  }

  /// Request storage permission
  Future<PermissionStatus> requestStoragePermission() async {
    final status = await Permission.storage.request();
    _storagePermissionGranted.value = status == PermissionStatus.granted;
    return status;
  }

  /// Request camera permission
  Future<PermissionStatus> requestCameraPermission() async {
    final status = await Permission.camera.request();
    _cameraPermissionGranted.value = status == PermissionStatus.granted;
    return status;
  }

  /// Request all critical permissions
  Future<Map<String, PermissionStatus>> requestAllCriticalPermissions() async {
    final results = <String, PermissionStatus>{};

    // Request location permission
    results['location'] = await requestLocationPermission();

    // Request notification permission
    results['notification'] = await requestNotificationPermission();

    // Request audio permission
    results['audio'] = await requestAudioPermission();

    return results;
  }

  /// Request all permissions
  Future<Map<String, PermissionStatus>> requestAllPermissions() async {
    final results = <String, PermissionStatus>{};

    // Request all permissions
    results['location'] = await requestLocationPermission();
    results['notification'] = await requestNotificationPermission();
    results['audio'] = await requestAudioPermission();
    results['storage'] = await requestStoragePermission();
    results['camera'] = await requestCameraPermission();

    return results;
  }

  /// Show permission explanation dialog
  Future<void> showPermissionExplanationDialog({
    required String title,
    required String message,
    required VoidCallback onContinue,
  }) async {
    return showDialog<void>(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Continue'),
              onPressed: () {
                Navigator.of(context).pop();
                onContinue();
              },
            ),
          ],
        );
      },
    );
  }

  /// Show permission denied dialog with option to open settings
  Future<void> showPermissionDeniedDialog({
    required String title,
    required String message,
    required String permissionName,
  }) async {
    return showDialog<void>(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Open Settings'),
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
            ),
          ],
        );
      },
    );
  }

  /// Check and request location permission with explanation
  Future<bool> checkAndRequestLocationPermission() async {
    final status = await Permission.location.status;

    if (status.isGranted) {
      _locationPermissionGranted.value = true;
      return true;
    }

    if (status.isDenied) {
      final result = await requestLocationPermission();
      if (result.isGranted) {
        return true;
      } else if (result.isPermanentlyDenied) {
        await showPermissionDeniedDialog(
          title: 'Location Permission Required',
          message:
              'This app needs location access to show your position on the map and provide driver services. Please enable location permission in settings.',
          permissionName: 'Location',
        );
      }
    }

    if (status.isPermanentlyDenied) {
      await showPermissionDeniedDialog(
        title: 'Location Permission Required',
        message:
            'This app needs location access to show your position on the map and provide driver services. Please enable location permission in settings.',
        permissionName: 'Location',
      );
    }

    return false;
  }

  /// Check and request notification permission with explanation
  Future<bool> checkAndRequestNotificationPermission() async {
    final status = await Permission.notification.status;

    if (status.isGranted) {
      _notificationPermissionGranted.value = true;
      return true;
    }

    if (status.isDenied) {
      final result = await requestNotificationPermission();
      if (result.isGranted) {
        return true;
      } else if (result.isPermanentlyDenied) {
        await showPermissionDeniedDialog(
          title: 'Notification Permission Required',
          message:
              'This app needs notification access to alert you about new blood test requests. Please enable notification permission in settings.',
          permissionName: 'Notification',
        );
      }
    }

    if (status.isPermanentlyDenied) {
      await showPermissionDeniedDialog(
        title: 'Notification Permission Required',
        message:
            'This app needs notification access to alert you about new blood test requests. Please enable notification permission in settings.',
        permissionName: 'Notification',
      );
    }

    return false;
  }

  /// Check and request audio permission with explanation
  Future<bool> checkAndRequestAudioPermission() async {
    final status = await Permission.microphone.status;

    if (status.isGranted) {
      _audioPermissionGranted.value = true;
      return true;
    }

    if (status.isDenied) {
      final result = await requestAudioPermission();
      if (result.isGranted) {
        return true;
      } else if (result.isPermanentlyDenied) {
        await showPermissionDeniedDialog(
          title: 'Audio Permission Required',
          message:
              'This app needs audio access to play notification sounds for incoming requests. Please enable microphone permission in settings.',
          permissionName: 'Audio',
        );
      }
    }

    if (status.isPermanentlyDenied) {
      await showPermissionDeniedDialog(
        title: 'Audio Permission Required',
        message:
            'This app needs audio access to play notification sounds for incoming requests. Please enable microphone permission in settings.',
        permissionName: 'Audio',
      );
    }

    return false;
  }

  /// Check and request all critical permissions
  Future<bool> checkAndRequestAllCriticalPermissions() async {
    bool allGranted = true;

    // Check and request location permission
    if (!await checkAndRequestLocationPermission()) {
      allGranted = false;
    }

    // Check and request notification permission
    if (!await checkAndRequestNotificationPermission()) {
      allGranted = false;
    }

    // Check and request audio permission
    if (!await checkAndRequestAudioPermission()) {
      allGranted = false;
    }

    return allGranted;
  }

  /// Get permission status summary
  Map<String, bool> getPermissionStatus() {
    return {
      'location': locationPermissionGranted,
      'audio': audioPermissionGranted,
      'notification': notificationPermissionGranted,
      'storage': storagePermissionGranted,
      'camera': cameraPermissionGranted,
    };
  }

  /// Refresh all permissions
  Future<void> refreshPermissions() async {
    await _checkAllPermissions();
  }
}
