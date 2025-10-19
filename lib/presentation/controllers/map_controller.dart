import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
// import 'package:firebase_database/firebase_database.dart';
import '../../core/services/location_service.dart';
import '../../core/services/firebase_service.dart';
import '../../core/services/audio_service.dart';
import '../../data/shared_preferences/local_storage_functions.dart';
import '../../data/shared_preferences/storage_key.dart';
import '../../core/theme/app_colors.dart';

class MapController extends GetxController {
  final LocationService _locationService = Get.find<LocationService>();
  final FirebaseService _firebaseService = Get.find<FirebaseService>();
  final AudioService _audioService = Get.find<AudioService>();

  // Map state
  final Rx<LatLng?> _currentLocation = Rx<LatLng?>(null);
  final Rx<LatLng?> _selectedLocation = Rx<LatLng?>(null);
  final RxString _selectedAddress = ''.obs;
  final RxBool _isMapReady = false.obs;
  final RxBool _isRequestPanelExpanded = false.obs;

  // Incoming request data
  final Rx<Map<String, dynamic>?> _incomingRequest =
      Rx<Map<String, dynamic>?>(null);
  final RxBool _hasIncomingRequest = false.obs;
  final RxBool _isProcessingRequest = false.obs;

  // Driver status
  final RxBool _isOnline = false.obs;
  final RxBool _isNavigating = false.obs;
  final RxString _driverName = 'Driver'.obs;
  final RxString _todayEarnings = '₹0'.obs;
  final RxInt _completedRequests = 0.obs;
  final RxInt _pendingRequests = 0.obs;

  // Getters
  LatLng? get currentLocation => _currentLocation.value;
  LatLng? get selectedLocation => _selectedLocation.value;
  String get selectedAddress => _selectedAddress.value;
  bool get isMapReady => _isMapReady.value;
  bool get isRequestPanelExpanded => _isRequestPanelExpanded.value;

  // Incoming request getters
  Map<String, dynamic>? get incomingRequest => _incomingRequest.value;
  bool get hasIncomingRequest => _hasIncomingRequest.value;
  bool get isProcessingRequest => _isProcessingRequest.value;

  // Driver getters
  bool get isOnline => _isOnline.value;
  bool get isNavigating => _isNavigating.value;
  String get driverName => _driverName.value;
  String get todayEarnings => _todayEarnings.value;
  int get completedRequests => _completedRequests.value;
  int get pendingRequests => _pendingRequests.value;

  // Location getters
  String get currentLocationFormatted {
    if (_currentLocation.value == null) {
      return 'Getting location...';
    }
    final lat = _currentLocation.value!.latitude;
    final lng = _currentLocation.value!.longitude;
    return '${lat.toStringAsFixed(6)}, ${lng.toStringAsFixed(6)}';
  }

  String get currentLocationAddress {
    return _selectedAddress.value.isNotEmpty
        ? _selectedAddress.value
        : 'Getting address...';
  }

  Future<void> refreshCurrentLocation() async {
    try {
      print('Refreshing current location...');
      final position = await _locationService.getCurrentLocation();
      if (position != null) {
        _currentLocation.value = LatLng(position.latitude, position.longitude);
        _selectedLocation.value = _currentLocation.value;
        _selectedAddress.value = _locationService.currentAddress;
        print(
            'Location refreshed: ${position.latitude}, ${position.longitude}');
      } else {
        print('Failed to get current location, using default');
        _currentLocation.value = const LatLng(28.6139, 77.2090);
        _selectedLocation.value = _currentLocation.value;
        _selectedAddress.value = 'Delhi, India';
      }
    } catch (e) {
      print('Error refreshing location: $e');
      // Set default location on error
      _currentLocation.value = const LatLng(28.6139, 77.2090);
      _selectedLocation.value = _currentLocation.value;
      _selectedAddress.value = 'Delhi, India';
    }
  }

  /// Ensure location is available for display
  Future<void> ensureLocationAvailable() async {
    if (_currentLocation.value == null) {
      print('Location not available, refreshing...');
      await refreshCurrentLocation();
    }
  }

  @override
  void onInit() {
    super.onInit();
    _initializeMap();
    _loadUserData();
  }

  /// Initialize map and location
  Future<void> _initializeMap() async {
    try {
      print('Initializing map and location...');

      // Try to get current location first
      await refreshCurrentLocation();

      // If location is still not available, set default
      if (_currentLocation.value == null) {
        print('No location available, setting default location');
        _currentLocation.value = const LatLng(28.6139, 77.2090); // Delhi, India
        _selectedLocation.value = _currentLocation.value;
        _selectedAddress.value = 'Delhi, India';
      }

      _isMapReady.value = true;
      print(
          'Map initialized with location: ${_currentLocation.value?.latitude}, ${_currentLocation.value?.longitude}');
    } catch (e) {
      print('Initialize map error: $e');
      // Set a default location even if there's an error
      _currentLocation.value = const LatLng(28.6139, 77.2090); // Delhi, India
      _selectedLocation.value = _currentLocation.value;
      _selectedAddress.value = 'Delhi, India';
      _isMapReady.value = true;
    }
  }

  /// Load user data from storage
  Future<void> _loadUserData() async {
    try {
      final userName = await getDataFromLocalStorage(
        prefKey: StorageKey.userDetails,
        dataType: StorageKey.jsonObjectString,
      ) as String?;

      if (userName != null) {
        // Parse user details from JSON string
        // For now, set a default name
        _driverName.value = 'John Doe';
      } else {
        _driverName.value = 'Anonymous User';
      }
    } catch (e) {
      print('Load user data error: $e');
      _driverName.value = 'Anonymous User';
    }
  }

  /// Update selected location on map tap
  void updateSelectedLocation(LatLng location, String address) {
    _selectedLocation.value = location;
    _selectedAddress.value = address;
  }

  /// Toggle request panel
  void toggleRequestPanel() {
    _isRequestPanelExpanded.value = !_isRequestPanelExpanded.value;
  }

  /// Show incoming request notification
  void showIncomingRequest(Map<String, dynamic> request) {
    print('MapController.showIncomingRequest called with: $request');
    _incomingRequest.value = request;
    _hasIncomingRequest.value = true;
    _isRequestPanelExpanded.value = true;
    print(
        'MapController: hasIncomingRequest set to ${_hasIncomingRequest.value}');

    // Play notification sound
    _playNotificationSound();

    Get.snackbar(
      'New Blood Test Request',
      'You have received a new blood test request',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColor.lightGreenConstant,
      colorText: AppColor.whiteColor,
      duration: const Duration(seconds: 3),
    );
  }

  /// Accept incoming request
  Future<void> acceptRequest() async {
    if (_incomingRequest.value == null) return;

    try {
      _isProcessingRequest.value = true;

      final userId = await _getDriverUserId();
      if (userId == null) {
        Get.snackbar(
          'Error',
          'User not authenticated',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Firebase commented out
      // final requestId = _incomingRequest.value!['id'];
      // Update request status to accepted
      // final success = await _firebaseService.update('/requests/$requestId', {
      //   'status': 'accepted',
      //   'acceptedBy': userId,
      //   'acceptedAt': DateTime.now().millisecondsSinceEpoch,
      //   'updatedAt': DateTime.now().millisecondsSinceEpoch,
      // });
      final success = true; // Mock success

      if (success) {
        Get.snackbar(
          'Request Accepted',
          'You have accepted the blood test request',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.lightGreenConstant,
          colorText: AppColor.whiteColor,
        );

        // Update driver stats
        _pendingRequests.value++;

        // Play success sound
        _audioService.playSuccessSound();

        // Clear the incoming request
        _clearIncomingRequest();
      }
      // Firebase commented out - else block removed since success is always true
    } catch (e) {
      print('Accept request error: $e');
      Get.snackbar(
        'Error',
        'An error occurred while accepting the request',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      _isProcessingRequest.value = false;
    }
  }

  /// Reject incoming request
  Future<void> rejectRequest() async {
    if (_incomingRequest.value == null) return;

    try {
      _isProcessingRequest.value = true;

      // Firebase commented out
      // final requestId = _incomingRequest.value!['id'];
      // Update request status to rejected
      // final success = await _firebaseService.update('/requests/$requestId', {
      //   'status': 'rejected',
      //   'rejectedAt': DateTime.now().millisecondsSinceEpoch,
      //   'updatedAt': DateTime.now().millisecondsSinceEpoch,
      // });
      final success = true; // Mock success

      if (success) {
        Get.snackbar(
          'Request Rejected',
          'You have rejected the blood test request',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.lightGry,
          colorText: AppColor.whiteColor,
        );

        // Play error sound
        _audioService.playErrorSound();

        // Clear the incoming request
        _clearIncomingRequest();
      }
      // Firebase commented out - else block removed since success is always true
    } catch (e) {
      print('Reject request error: $e');
      Get.snackbar(
        'Error',
        'An error occurred while rejecting the request',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      _isProcessingRequest.value = false;
    }
  }

  /// Clear incoming request
  void _clearIncomingRequest() {
    _incomingRequest.value = null;
    _hasIncomingRequest.value = false;
    _isRequestPanelExpanded.value = false;
  }

  /// Play notification sound
  void _playNotificationSound() {
    _audioService.playNotificationSound();
  }

  /// Listen for incoming requests
  void _listenForRequests() {
    // Firebase commented out
    // Listen to Firebase for new requests
    // _firebaseService.onChildAdded('requests', (DatabaseEvent event) {
    //   if (event.snapshot.value != null) {
    //     final requestData =
    //         Map<String, dynamic>.from(event.snapshot.value as Map);

    //     // Only show requests that are pending and not from this driver
    //     if (requestData['status'] == 'pending') {
    //       showIncomingRequest(requestData);
    //     }
    //   }
    // });
    print('Firebase request listening disabled');
  }

  /// Get distance to selected location
  double getDistanceToSelected() {
    if (_currentLocation.value == null || _selectedLocation.value == null) {
      return 0.0;
    }

    return _locationService.getDistanceToTarget(
      _selectedLocation.value!.latitude,
      _selectedLocation.value!.longitude,
    );
  }

  /// Calculate distance to user from incoming request
  double getDistanceToUser() {
    if (_currentLocation.value == null || _incomingRequest.value == null) {
      return 0.0;
    }

    final userLocation = _incomingRequest.value!['userLocation'];
    if (userLocation == null) {
      return 0.0;
    }

    final userLat = userLocation['latitude']?.toDouble() ?? 0.0;
    final userLng = userLocation['longitude']?.toDouble() ?? 0.0;

    if (userLat == 0.0 || userLng == 0.0) {
      return 0.0;
    }

    // Calculate distance between driver and user
    return Geolocator.distanceBetween(
      _currentLocation.value!.latitude,
      _currentLocation.value!.longitude,
      userLat,
      userLng,
    );
  }

  /// Calculate distance to laboratory
  double getDistanceToLaboratory() {
    if (_currentLocation.value == null || _incomingRequest.value == null) {
      return 0.0;
    }

    final labLocation = _incomingRequest.value!['laboratoryLocation'];
    if (labLocation == null) {
      return 0.0;
    }

    final labLat = labLocation['latitude']?.toDouble() ?? 0.0;
    final labLng = labLocation['longitude']?.toDouble() ?? 0.0;

    if (labLat == 0.0 || labLng == 0.0) {
      return 0.0;
    }

    // Calculate distance between driver and laboratory
    return Geolocator.distanceBetween(
      _currentLocation.value!.latitude,
      _currentLocation.value!.longitude,
      labLat,
      labLng,
    );
  }

  /// Get formatted distance string (km or meters)
  String getFormattedDistance() {
    final distance = getDistanceToUser();

    if (distance == 0.0) {
      return 'Distance not available';
    }

    if (distance < 1000) {
      // Less than 1 km, show in meters
      return '${distance.toStringAsFixed(0)} m';
    } else {
      // 1 km or more, show in km
      return '${(distance / 1000).toStringAsFixed(1)} km';
    }
  }

  /// Get formatted laboratory distance string (km or meters)
  String getFormattedLaboratoryDistance() {
    final distance = getDistanceToLaboratory();

    if (distance == 0.0) {
      return 'Distance not available';
    }

    if (distance < 1000) {
      // Less than 1 km, show in meters
      return '${distance.toStringAsFixed(0)} m';
    } else {
      // 1 km or more, show in km
      return '${(distance / 1000).toStringAsFixed(1)} km';
    }
  }

  /// Center map on current location
  void centerOnCurrentLocation() {
    if (_currentLocation.value != null) {
      _selectedLocation.value = _currentLocation.value;
      _selectedAddress.value = _locationService.currentAddress;
    }
  }

  /// Toggle driver online/offline status
  void toggleDriverStatus() {
    _isOnline.value = !_isOnline.value;

    if (_isOnline.value) {
      _startDriverSession();
    } else {
      _stopDriverSession();
    }

    Get.snackbar(
      'Driver Status',
      _isOnline.value ? 'You are now online' : 'You are now offline',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor:
          _isOnline.value ? AppColor.lightGreenConstant : AppColor.lightGry,
      colorText: AppColor.whiteColor,
    );
  }

  /// Toggle navigation mode
  void toggleNavigation() {
    _isNavigating.value = !_isNavigating.value;

    Get.snackbar(
      'Navigation',
      _isNavigating.value
          ? 'Navigation mode enabled'
          : 'Navigation mode disabled',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.lightGreenConstant,
      colorText: AppColor.whiteColor,
    );
  }

  /// Start driver session
  void _startDriverSession() {
    // Start listening for requests
    _listenForRequests();

    // Update driver status in Firebase
    _updateDriverStatus(true);

    // Simulate incoming request for testing (remove in production)
    _simulateIncomingRequest();
  }

  /// Simulate incoming request for testing
  void _simulateIncomingRequest() {
    // This is for testing purposes - remove in production
    Future.delayed(const Duration(seconds: 3), () {
      // Changed from 5 to 3 seconds
      if (_isOnline.value && !_hasIncomingRequest.value) {
        final testRequest = {
          'id': 'test-request-${DateTime.now().millisecondsSinceEpoch}',
          'userName': 'Sarah Johnson',
          'userLocation': {
            'latitude': 28.5355, // Gurgaon coordinates
            'longitude': 77.3910,
            'address': 'Gurgaon, Haryana, India',
          },
          'laboratoryLocation': {
            'latitude': 28.4595, // Noida laboratory coordinates
            'longitude': 77.0266,
            'address': 'Apollo Hospital, Noida, Uttar Pradesh',
            'name': 'Apollo Diagnostics Center',
            'phone': '+91-9876543210',
          },
          'bloodTestInfo': 'Blood Sugar Test',
          'price': '₹750',
          'status': 'pending',
          'createdAt': DateTime.now().millisecondsSinceEpoch,
        };
        showIncomingRequest(testRequest);
      }
    });
  }

  /// Stop driver session
  void _stopDriverSession() {
    // Stop listening for requests
    // Update driver status in Firebase
    _updateDriverStatus(false);
  }

  /// Update driver status in Firebase
  Future<void> _updateDriverStatus(bool isOnline) async {
    try {
      // Check if Firebase is initialized
      if (!_firebaseService.isInitialized) {
        print('Firebase not initialized, skipping driver status update');
        return;
      }

      // Firebase commented out
      // final userId = await _getDriverUserId();
      // if (userId != null) {
      //   await _firebaseService.update('/drivers/$userId', {
      //     'isOnline': isOnline,
      //     'lastSeen': DateTime.now().toIso8601String(),
      //     'location': _currentLocation.value != null
      //         ? {
      //             'latitude': _currentLocation.value!.latitude,
      //             'longitude': _currentLocation.value!.longitude,
      //           }
      //         : null,
      //   });
      // }
      print('Firebase driver status update disabled');
    } catch (e) {
      print('Error updating driver status: $e');
    }
  }

  /// Get current user ID for driver
  Future<String?> _getDriverUserId() async {
    try {
      final userId = await getDataFromLocalStorage(
        prefKey: StorageKey.objectID,
        dataType: StorageKey.stringType,
      );
      return userId as String?;
    } catch (e) {
      print('Error getting user ID: $e');
      return null;
    }
  }

  /// Update today's earnings
  void updateEarnings(double amount) {
    final currentEarnings =
        double.tryParse(_todayEarnings.value.replaceAll('₹', '')) ?? 0.0;
    final newEarnings = currentEarnings + amount;
    _todayEarnings.value = '₹${newEarnings.toStringAsFixed(0)}';
  }

  /// Complete a request
  void completeRequest(String requestId) {
    _completedRequests.value++;
    updateEarnings(500.0); // Assuming ₹500 per request

    Get.snackbar(
      'Request Completed',
      'You earned ₹500 for this request',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.lightGreenConstant,
      colorText: AppColor.whiteColor,
    );
  }
}
