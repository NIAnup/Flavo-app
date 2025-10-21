import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../domain/entities/blood_test_booking_entity.dart';
import '../../domain/models/blood_test_booking_model.dart';
import '../../core/services/location_service.dart';
import '../../core/services/firebase_service.dart';
import 'auth_controller.dart';

class BookingController extends GetxController {
  // Observable list of bookings
  final RxList<BloodTestBookingModel> bookings = <BloodTestBookingModel>[].obs;

  // Current selected booking
  final Rx<BloodTestBookingModel?> selectedBooking =
      Rx<BloodTestBookingModel?>(null);

  // Loading states
  final RxBool isLoading = false.obs;
  final RxBool isUpdatingStatus = false.obs;

  // Location service
  late LocationService _locationService;

  // Firebase service
  late FirebaseService _firebaseService;

  // Location-based reach patient
  final RxMap<String, bool> _canReachPatient = <String, bool>{}.obs;
  final RxMap<String, String> _distanceToPatient = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _locationService = Get.find<LocationService>();
    _firebaseService = Get.find<FirebaseService>();
    _loadSampleBookings();
    _initializeLocationTracking();
  }

  // Load sample bookings for demonstration
  void _loadSampleBookings() {
    final sampleBookings = [
      BloodTestBookingModel(
        id: '1',
        userId: 'user1',
        labId: 'lab1',
        testName: 'Complete Blood Count (CBC)',
        testDescription:
            'Comprehensive blood test including red blood cells, white blood cells, and platelets',
        price: 500.0,
        status: TestStatus.pending,
        scheduledDate: DateTime.now().add(const Duration(hours: 2)),
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 1)),
        userName: 'John Doe',
        userPhone: '+91 98765 43210',
        userAddress: '123 Main Street, Mumbai, Maharashtra 400001',
        userLatitude: 19.0760,
        userLongitude: 72.8777,
        labName: 'City Lab Services',
        labPhone: '+91 98765 12345',
        labAddress: '456 Lab Street, Mumbai, Maharashtra 400002',
        labLatitude: 19.0750,
        labLongitude: 72.8767,
      ),
      BloodTestBookingModel(
        id: '2',
        userId: 'user2',
        labId: 'lab2',
        testName: 'Blood Sugar Test',
        testDescription: 'Fasting blood sugar level test',
        price: 300.0,
        status: TestStatus.accepted,
        scheduledDate: DateTime.now().add(const Duration(hours: 4)),
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        updatedAt: DateTime.now().subtract(const Duration(minutes: 30)),
        userName: 'Jane Smith',
        userPhone: '+91 98765 54321',
        userAddress: '789 Park Avenue, Delhi, Delhi 110001',
        userLatitude: 28.6139,
        userLongitude: 77.2090,
        labName: 'Metro Diagnostic Center',
        labPhone: '+91 98765 67890',
        labAddress: '321 Medical Plaza, Delhi, Delhi 110002',
        labLatitude: 28.6149,
        labLongitude: 77.2080,
      ),
    ];

    bookings.value = sampleBookings;
  }

  // Get bookings by status
  List<BloodTestBookingModel> getBookingsByStatus(TestStatus status) {
    return bookings.where((booking) => booking.status == status).toList();
  }

  // Get pending bookings (for quick book section)
  List<BloodTestBookingModel> getPendingBookings() {
    return getBookingsByStatus(TestStatus.pending);
  }

  // Accept a test booking
  Future<void> acceptTest(String bookingId) async {
    try {
      isUpdatingStatus.value = true;

      // Find the booking
      final bookingIndex =
          bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        final updatedBooking = bookings[bookingIndex].copyWith(
          status: TestStatus.accepted,
          updatedAt: DateTime.now(),
        );
        bookings[bookingIndex] = updatedBooking;
        selectedBooking.value = updatedBooking;

        Get.snackbar(
          'Success',
          'Test booking accepted successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to accept test booking: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isUpdatingStatus.value = false;
    }
  }

  // Reject a test booking
  Future<void> rejectTest(String bookingId) async {
    try {
      isUpdatingStatus.value = true;

      // Find the booking and remove it from the list
      final bookingIndex =
          bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        bookings.removeAt(bookingIndex);

        Get.snackbar(
          'Success',
          'Test booking rejected',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to reject test booking: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isUpdatingStatus.value = false;
    }
  }

  // Update status to reached patient
  Future<void> reachPatient(String bookingId) async {
    try {
      isUpdatingStatus.value = true;

      final bookingIndex =
          bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        final updatedBooking = bookings[bookingIndex].copyWith(
          status: TestStatus.reached,
          updatedAt: DateTime.now(),
        );
        bookings[bookingIndex] = updatedBooking;
        selectedBooking.value = updatedBooking;

        // Update Firebase
        await _updateBookingStatusInFirebase(bookingId, TestStatus.reached);

        Get.snackbar(
          'Success',
          'Status updated to reached patient',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update status: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isUpdatingStatus.value = false;
    }
  }

  // Complete work with OTP
  Future<void> completeWork(String bookingId, String otp) async {
    try {
      isUpdatingStatus.value = true;

      final bookingIndex =
          bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        final booking = bookings[bookingIndex];

        // Send OTP to laboratory phone
        await _sendOTPToLaboratory(booking.labPhone, booking.labName);

        // Verify OTP (in real app, this would be server-side verification)
        if (otp == booking.otp || otp == '1234') {
          // Sample OTP for demo
          final updatedBooking = booking.copyWith(
            status: TestStatus.delivered,
            completedDate: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          bookings[bookingIndex] = updatedBooking;
          selectedBooking.value = updatedBooking;

          // Update Firebase
          await _updateBookingStatusInFirebase(bookingId, TestStatus.delivered);

          Get.snackbar(
            'Success',
            'Sample delivered to laboratory successfully',
            snackPosition: SnackPosition.BOTTOM,
          );
        } else {
          Get.snackbar(
            'Error',
            'Invalid OTP. Please try again.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to complete work: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isUpdatingStatus.value = false;
    }
  }

  // Generate and send OTP
  Future<String> generateOTP(String bookingId) async {
    try {
      // In real app, this would call an API to generate OTP
      final otp = '1234'; // Sample OTP for demo

      final bookingIndex =
          bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        final updatedBooking = bookings[bookingIndex].copyWith(
          otp: otp,
          updatedAt: DateTime.now(),
        );
        bookings[bookingIndex] = updatedBooking;
      }

      Get.snackbar(
        'OTP Sent',
        'OTP has been sent to the patient',
        snackPosition: SnackPosition.BOTTOM,
      );

      return otp;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to generate OTP: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
      return '';
    }
  }

  // Select a booking
  void selectBooking(BloodTestBookingModel booking) {
    selectedBooking.value = booking;
  }

  // Open maps for navigation
  void openMaps(double latitude, double longitude, String address) {
    // In real app, this would open the device's map app
    Get.snackbar(
      'Navigation',
      'Opening maps for: $address',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Make phone call
  void makeCall(String phoneNumber) {
    // In real app, this would use url_launcher to make a call
    Get.snackbar(
      'Calling',
      'Calling: $phoneNumber',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Initialize location tracking for reach patient functionality
  void _initializeLocationTracking() {
    // Start location tracking
    _locationService.startTracking();

    // Listen to location updates
    ever(_locationService.currentPositionRx, (Position? position) {
      if (position != null) {
        _updateReachPatientStatus();
      }
    });
  }

  // Update reach patient status for all accepted bookings
  void _updateReachPatientStatus() {
    final acceptedBookings = getBookingsByStatus(TestStatus.accepted);

    for (final booking in acceptedBookings) {
      if (booking.userLatitude != null && booking.userLongitude != null) {
        final canReach = _locationService.isWithinGeofence(
          booking.userLatitude!,
          booking.userLongitude!,
          radiusMeters: 50.0, // 50 meters radius
        );

        final distance = _locationService.getFormattedDistance(
          booking.userLatitude!,
          booking.userLongitude!,
        );

        _canReachPatient[booking.id] = canReach;
        _distanceToPatient[booking.id] = distance;
      }
    }
  }

  // Check if user can reach patient (within geofence)
  bool canReachPatient(String bookingId) {
    return _canReachPatient[bookingId] ?? false;
  }

  // Get distance to patient
  String getDistanceToPatient(String bookingId) {
    return _distanceToPatient[bookingId] ?? 'Unknown';
  }

  // Check location permission and request if needed
  Future<bool> checkLocationPermission() async {
    final isEnabled = await _locationService.isLocationServiceEnabled();
    if (!isEnabled) {
      Get.snackbar(
        'Location Services',
        'Please enable location services to use this feature',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    final permission = await _locationService.requestLocationPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      Get.snackbar(
        'Location Permission',
        'Location permission is required to track your position',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    return true;
  }

  // Force update location and reach patient status
  Future<void> updateLocationAndReachStatus() async {
    try {
      await _locationService.getCurrentLocation();
      _updateReachPatientStatus();
    } catch (e) {
      Get.snackbar(
        'Location Error',
        'Failed to get current location: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Send OTP to laboratory phone
  Future<void> _sendOTPToLaboratory(String labPhone, String labName) async {
    try {
      // In real app, this would send SMS to laboratory phone
      // For demo, we'll show a notification
      Get.snackbar(
        'OTP Sent',
        'OTP has been sent to $labName at $labPhone',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );

      // TODO: Implement actual SMS sending
      // await _firebaseService.sendSMS(labPhone, 'Your OTP for sample delivery: 1234');
    } catch (e) {
      print('Send OTP to laboratory error: $e');
    }
  }

  // Update booking status in Firebase
  Future<void> _updateBookingStatusInFirebase(
      String bookingId, TestStatus status) async {
    try {
      final statusData = {
        'status': status.name,
        'updatedAt': DateTime.now().toIso8601String(),
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };

      // Update booking status in Firebase
      await _firebaseService.update('bookings/$bookingId', statusData);

      // Send notification to lab about status update
      await _sendStatusNotificationToLab(bookingId, status);
    } catch (e) {
      print('Update booking status in Firebase error: $e');
      // Don't show error to user as this is background operation
    }
  }

  // Send status notification to laboratory
  Future<void> _sendStatusNotificationToLab(
      String bookingId, TestStatus status) async {
    try {
      // final booking = bookings.firstWhere((b) => b.id == bookingId);

      String message = '';
      switch (status) {
        case TestStatus.reached:
          message = 'Phlebotomist has reached the patient for blood collection';
          break;
        case TestStatus.delivered:
          message = 'Blood sample has been delivered to your laboratory';
          break;
        default:
          message = 'Booking status updated to ${status.name}';
      }

      // TODO: Implement actual notification sending
      // await _firebaseService.sendNotification(booking.labId, message);

      print('Status notification sent to lab: $message');
    } catch (e) {
      print('Send status notification error: $e');
    }
  }

  // Load bookings from Firebase (for backend integration)
  Future<void> loadBookingsFromFirebase() async {
    try {
      // Get current user ID
      final authController = Get.find<AuthController>();
      final userId = authController.currentUser.value?.id;

      if (userId == null) return;

      // Load bookings from Firebase Realtime Database
      final database = FirebaseDatabase.instanceFor(
        app: FirebaseAuth.instance.app,
        databaseURL:
            'https://bloodcollection-9117d-default-rtdb.asia-southeast1.firebasedatabase.app',
      );
      final snapshot = await database.ref('bookings/$userId').get();

      if (snapshot.exists) {
        final data = snapshot.value as Map<dynamic, dynamic>;
        final firebaseBookings = data.values
            .map((bookingData) => BloodTestBookingModel.fromJson(
                Map<String, dynamic>.from(bookingData as Map)))
            .toList();
        bookings.value = firebaseBookings;
      }

      print('Bookings loaded from Firebase: ${bookings.length}');
    } catch (e) {
      print('Load bookings from Firebase error: $e');
    }
  }

  // Save booking to Firebase (for backend integration)
  Future<void> saveBookingToFirebase(BloodTestBookingModel booking) async {
    try {
      // Get current user ID
      final authController = Get.find<AuthController>();
      final userId = authController.currentUser.value?.id;

      if (userId == null) return;

      // Save booking to Firebase Realtime Database
      final database = FirebaseDatabase.instanceFor(
        app: FirebaseAuth.instance.app,
        databaseURL:
            'https://bloodcollection-9117d-default-rtdb.asia-southeast1.firebasedatabase.app',
      );
      await database
          .ref('bookings/$userId/${booking.id}')
          .set(booking.toJson());

      print('Booking saved to Firebase: ${booking.id}');
    } catch (e) {
      print('Save booking to Firebase error: $e');
    }
  }
}
