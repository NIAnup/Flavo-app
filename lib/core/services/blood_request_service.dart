import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_auth_service.dart';
import 'firebase_messaging_service.dart';

class BloodRequestService extends GetxService {
  final FirebaseDatabase _database = FirebaseDatabase.instanceFor(
    app: FirebaseAuth.instance.app,
    databaseURL:
        'https://bloodcollection-9117d-default-rtdb.asia-southeast1.firebasedatabase.app',
  );
  final FirebaseAuthService _authService = Get.put(FirebaseAuthService());
  final FirebaseMessagingService _messagingService =
      Get.find<FirebaseMessagingService>();

  final RxList<Map<String, dynamic>> _activeRequests =
      <Map<String, dynamic>>[].obs;
  final RxBool _isListening = false.obs;

  List<Map<String, dynamic>> get activeRequests => _activeRequests;
  bool get isListening => _isListening.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    await _startListeningForRequests();
  }

  // Start listening for blood requests
  Future<void> _startListeningForRequests() async {
    try {
      _database
          .ref('blood_requests')
          .orderByChild('status')
          .equalTo('pending')
          .onValue
          .listen((event) {
        _activeRequests.clear();
        if (event.snapshot.exists) {
          final data = event.snapshot.value as Map<dynamic, dynamic>;
          data.forEach((key, value) {
            if (value is Map && value['status'] == 'pending') {
              final requestData = Map<String, dynamic>.from(value);
              requestData['id'] = key;
              _activeRequests.add(requestData);
            }
          });
        }
        _isListening.value = true;
      });
    } catch (e) {
      print('Error listening for blood requests: $e');
    }
  }

  // Create a new blood request (for testing/admin purposes)
  Future<void> createBloodRequest({
    required String patientName,
    required String bloodType,
    required String location,
    required String urgency,
    required String phone,
    required double latitude,
    required double longitude,
    String? notes,
  }) async {
    try {
      final requestData = {
        'patientName': patientName,
        'bloodType': bloodType,
        'location': location,
        'urgency': urgency,
        'phone': phone,
        'latitude': latitude,
        'longitude': longitude,
        'notes': notes ?? '',
        'status': 'pending',
        'createdAt': ServerValue.timestamp,
        'updatedAt': ServerValue.timestamp,
        'assignedCollector': null,
        'completedAt': null,
      };

      final newRequestRef = await _database.ref('blood_requests').push();
      await newRequestRef.set(requestData);

      // Send notification to nearby collectors
      await _sendNotificationToCollectors(newRequestRef.key!, requestData);

      print('Blood request created with ID: ${newRequestRef.key}');
    } catch (e) {
      print('Error creating blood request: $e');
    }
  }

  // Send notification to nearby collectors
  Future<void> _sendNotificationToCollectors(
      String requestId, Map<String, dynamic> requestData) async {
    try {
      // Get all verified collectors
      final collectorsSnapshot = await _database.ref('users').get();

      if (collectorsSnapshot.exists) {
        final collectorsData =
            collectorsSnapshot.value as Map<dynamic, dynamic>;
        final collectorTokens = <String>[];

        collectorsData.forEach((key, value) {
          if (value is Map &&
              value['verified'] == true &&
              value['fcmToken'] != null) {
            collectorTokens.add(value['fcmToken']);
          }
        });

        if (collectorTokens.isNotEmpty) {
          await _messagingService.sendBloodRequestNotification(
            requestId: requestId,
            patientName: requestData['patientName'],
            bloodType: requestData['bloodType'],
            location: requestData['location'],
            urgency: requestData['urgency'],
            phone: requestData['phone'],
            latitude: requestData['latitude'],
            longitude: requestData['longitude'],
            collectorTokens: collectorTokens,
          );
        }
      }
    } catch (e) {
      print('Error sending notification to collectors: $e');
    }
  }

  // Accept a blood request
  Future<void> acceptBloodRequest(String requestId) async {
    try {
      final user = _authService.currentUser;
      if (user == null) return;

      await _database.ref('blood_requests/$requestId').update({
        'status': 'accepted',
        'assignedCollector': user.uid,
        'acceptedAt': ServerValue.timestamp,
        'updatedAt': ServerValue.timestamp,
      });

      // Remove from active requests
      _activeRequests.removeWhere((request) => request['id'] == requestId);

      print('Blood request $requestId accepted by ${user.uid}');
    } catch (e) {
      print('Error accepting blood request: $e');
    }
  }

  // Reject a blood request
  Future<void> rejectBloodRequest(String requestId) async {
    try {
      // Simply remove from local active requests
      _activeRequests.removeWhere((request) => request['id'] == requestId);

      print('Blood request $requestId rejected');
    } catch (e) {
      print('Error rejecting blood request: $e');
    }
  }

  // Complete a blood request
  Future<void> completeBloodRequest(String requestId, {String? notes}) async {
    try {
      await _database.ref('blood_requests/$requestId').update({
        'status': 'completed',
        'completedAt': ServerValue.timestamp,
        'updatedAt': ServerValue.timestamp,
        'completionNotes': notes ?? '',
      });

      print('Blood request $requestId completed');
    } catch (e) {
      print('Error completing blood request: $e');
    }
  }

  // Get user's assigned requests
  Stream<List<Map<String, dynamic>>> getUserAssignedRequests(String userId) {
    return _database
        .ref('blood_requests')
        .orderByChild('assignedCollector')
        .equalTo(userId)
        .onValue
        .map((event) {
      final List<Map<String, dynamic>> requests = [];
      if (event.snapshot.exists) {
        final data = event.snapshot.value as Map<dynamic, dynamic>;
        data.forEach((key, value) {
          if (value is Map &&
              (value['status'] == 'accepted' ||
                  value['status'] == 'in_progress')) {
            final requestData = Map<String, dynamic>.from(value);
            requestData['id'] = key;
            requests.add(requestData);
          }
        });
      }
      return requests;
    });
  }

  // Get user's completed requests
  Stream<List<Map<String, dynamic>>> getUserCompletedRequests(String userId) {
    return _database
        .ref('blood_requests')
        .orderByChild('assignedCollector')
        .equalTo(userId)
        .onValue
        .map((event) {
      final List<Map<String, dynamic>> requests = [];
      if (event.snapshot.exists) {
        final data = event.snapshot.value as Map<dynamic, dynamic>;
        data.forEach((key, value) {
          if (value is Map && value['status'] == 'completed') {
            final requestData = Map<String, dynamic>.from(value);
            requestData['id'] = key;
            requests.add(requestData);
          }
        });
      }
      // Sort by completion date (most recent first)
      requests.sort(
          (a, b) => (b['completedAt'] ?? 0).compareTo(a['completedAt'] ?? 0));
      return requests.take(20).toList();
    });
  }

  // Update request status
  Future<void> updateRequestStatus(String requestId, String status,
      {Map<String, dynamic>? additionalData}) async {
    try {
      final updateData = {
        'status': status,
        'updatedAt': ServerValue.timestamp,
        ...?additionalData,
      };

      await _database.ref('blood_requests/$requestId').update(updateData);

      print('Blood request $requestId status updated to $status');
    } catch (e) {
      print('Error updating request status: $e');
    }
  }

  // Get request details
  Future<Map<String, dynamic>?> getRequestDetails(String requestId) async {
    try {
      final snapshot = await _database.ref('blood_requests/$requestId').get();
      if (snapshot.exists) {
        final data = snapshot.value as Map<dynamic, dynamic>;
        final requestData = Map<String, dynamic>.from(data);
        requestData['id'] = requestId;
        return requestData;
      }
      return null;
    } catch (e) {
      print('Error getting request details: $e');
      return null;
    }
  }
}
