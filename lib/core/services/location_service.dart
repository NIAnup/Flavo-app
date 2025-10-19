import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'firebase_service.dart';
import '../../data/shared_preferences/local_storage_functions.dart';
import '../../data/shared_preferences/storage_key.dart';

class LocationService extends GetxService {
  static LocationService get to => Get.find();

  final FirebaseService _firebaseService = Get.find<FirebaseService>();

  // Location state
  final Rx<Position?> _currentPosition = Rx<Position?>(null);
  final RxString _currentAddress = ''.obs;
  final RxBool _isTrackingEnabled = false.obs;
  final RxBool _isLocationPermissionGranted = false.obs;

  // Debouncer
  Timer? _locationTimer;
  Position? _lastSentPosition;
  static const Duration _debounceInterval = Duration(seconds: 10);
  static const double _locationThreshold = 5.0; // meters

  // Getters
  Position? get currentPosition => _currentPosition.value;
  String get currentAddress => _currentAddress.value;
  bool get isTrackingEnabled => _isTrackingEnabled.value;
  bool get isLocationPermissionGranted => _isLocationPermissionGranted.value;

  // Observable getters for reactive programming
  Rx<Position?> get currentPositionRx => _currentPosition;
  RxString get currentAddressRx => _currentAddress;

  @override
  void onInit() {
    super.onInit();
    _initializeLocationService();
  }

  @override
  void onClose() {
    _locationTimer?.cancel();
    super.onClose();
  }

  Future<void> _initializeLocationService() async {
    await _checkLocationPermission();
    if (_isLocationPermissionGranted.value) {
      await _getCurrentLocation();
    }
  }

  /// Check and request location permission
  Future<bool> _checkLocationPermission() async {
    try {
      final status = await Permission.location.status;

      if (status.isGranted) {
        _isLocationPermissionGranted.value = true;
        return true;
      }

      if (status.isDenied) {
        final result = await Permission.location.request();
        _isLocationPermissionGranted.value = result.isGranted;
        return result.isGranted;
      }

      if (status.isPermanentlyDenied) {
        _isLocationPermissionGranted.value = false;
        Get.snackbar(
          'Location Permission',
          'Location permission is permanently denied. Please enable it in settings.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return false;
      }

      return false;
    } catch (e) {
      print('Location permission error: $e');
      return false;
    }
  }

  /// Get current location (public method)
  Future<Position?> getCurrentLocation() async {
    return await _getCurrentLocation();
  }

  /// Get current location (private method)
  Future<Position?> _getCurrentLocation() async {
    try {
      if (!_isLocationPermissionGranted.value) {
        await _checkLocationPermission();
        if (!_isLocationPermissionGranted.value) return null;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      _currentPosition.value = position;
      await _getAddressFromPosition(position);

      return position;
    } catch (e) {
      print('Get current location error: $e');
      return null;
    }
  }

  /// Get address from position
  Future<void> _getAddressFromPosition(Position position) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        _currentAddress.value = _formatAddress(placemark);
      }
    } catch (e) {
      print('Get address error: $e');
    }
  }

  /// Format address from placemark
  String _formatAddress(Placemark placemark) {
    final parts = <String>[];

    if (placemark.street?.isNotEmpty == true) parts.add(placemark.street!);
    if (placemark.locality?.isNotEmpty == true) parts.add(placemark.locality!);
    if (placemark.administrativeArea?.isNotEmpty == true)
      parts.add(placemark.administrativeArea!);
    if (placemark.country?.isNotEmpty == true) parts.add(placemark.country!);

    return parts.join(', ');
  }

  /// Start location tracking
  void startTracking() {
    if (!_isLocationPermissionGranted.value) {
      Get.snackbar(
        'Permission Required',
        'Location permission is required to start tracking.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    _isTrackingEnabled.value = true;
    _startLocationTimer();
  }

  /// Stop location tracking
  void stopTracking() {
    _isTrackingEnabled.value = false;
    _locationTimer?.cancel();
  }

  /// Toggle tracking state
  void toggleTracking() {
    if (_isTrackingEnabled.value) {
      stopTracking();
    } else {
      startTracking();
    }
  }

  /// Start location timer with debouncer
  void _startLocationTimer() {
    _locationTimer?.cancel();
    _locationTimer = Timer.periodic(_debounceInterval, (timer) async {
      if (!_isTrackingEnabled.value) {
        timer.cancel();
        return;
      }

      await _updateLocationIfChanged();
    });
  }

  /// Update location if it has changed significantly
  Future<void> _updateLocationIfChanged() async {
    try {
      final position = await _getCurrentLocation();
      if (position == null) return;

      // Check if location has changed significantly
      if (_lastSentPosition != null) {
        final distance = Geolocator.distanceBetween(
          _lastSentPosition!.latitude,
          _lastSentPosition!.longitude,
          position.latitude,
          position.longitude,
        );

        if (distance < _locationThreshold) {
          return; // Location hasn't changed enough
        }
      }

      // Send location to Firebase
      await _sendLocationToFirebase(position);
      _lastSentPosition = position;
    } catch (e) {
      print('Update location error: $e');
    }
  }

  /// Send location to Firebase
  Future<void> _sendLocationToFirebase(Position position) async {
    try {
      final userId = await _getCurrentUserId();
      if (userId == null) return;

      final locationData = {
        'latitude': position.latitude,
        'longitude': position.longitude,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'accuracy': position.accuracy,
        'altitude': position.altitude,
        'heading': position.heading,
        'speed': position.speed,
        'address': _currentAddress.value,
      };

      await _firebaseService.update('locations/$userId', locationData);
    } catch (e) {
      print('Send location to Firebase error: $e');
    }
  }

  /// Get current user ID from storage
  Future<String?> _getCurrentUserId() async {
    try {
      final userId = await getDataFromLocalStorage(
        prefKey: StorageKey.objectID,
        dataType: StorageKey.stringType,
      ) as String?;
      return userId;
    } catch (e) {
      print('Get user ID error: $e');
      return null;
    }
  }

  /// Get distance between two positions
  double getDistanceBetween(Position pos1, Position pos2) {
    return Geolocator.distanceBetween(
      pos1.latitude,
      pos1.longitude,
      pos2.latitude,
      pos2.longitude,
    );
  }

  /// Get distance from current position to target
  double getDistanceToTarget(double targetLat, double targetLng) {
    if (_currentPosition.value == null) return 0.0;

    return Geolocator.distanceBetween(
      _currentPosition.value!.latitude,
      _currentPosition.value!.longitude,
      targetLat,
      targetLng,
    );
  }

  /// Check if user is within geofence radius of target location
  bool isWithinGeofence(double targetLat, double targetLng,
      {double radiusMeters = 50.0}) {
    if (_currentPosition.value == null) return false;

    final distance = getDistanceToTarget(targetLat, targetLng);
    return distance <= radiusMeters;
  }

  /// Get formatted distance string
  String getFormattedDistance(double targetLat, double targetLng) {
    if (_currentPosition.value == null) return 'Unknown distance';

    final distance = getDistanceToTarget(targetLat, targetLng);

    if (distance < 1000) {
      return '${distance.toStringAsFixed(0)}m';
    } else {
      return '${(distance / 1000).toStringAsFixed(1)}km';
    }
  }

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled() async {
    try {
      return await Geolocator.isLocationServiceEnabled();
    } catch (e) {
      print('Check location service error: $e');
      return false;
    }
  }

  /// Request location permission with detailed status
  Future<LocationPermission> requestLocationPermission() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return permission;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return permission;
      }

      _isLocationPermissionGranted.value =
          permission == LocationPermission.whileInUse ||
              permission == LocationPermission.always;

      return permission;
    } catch (e) {
      print('Request location permission error: $e');
      return LocationPermission.denied;
    }
  }
}
