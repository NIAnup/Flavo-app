import 'package:get/get.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'firebase_auth_service.dart';
import '../../presentation/components/blood_request_popup.dart';

class FirebaseMessagingService extends GetxService {
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final FirebaseAuthService _authService = Get.put(FirebaseAuthService());

  final RxString _fcmToken = ''.obs;
  final RxBool _isInitialized = false.obs;

  String get fcmToken => _fcmToken.value;
  bool get isInitialized => _isInitialized.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    await _initializeNotifications();
    await _initializeFCM();
  }

  // Initialize local notifications
  Future<void> _initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  // Initialize Firebase Cloud Messaging (simplified for now)
  Future<void> _initializeFCM() async {
    try {
      // Generate a mock FCM token for now
      _fcmToken.value =
          'mock_fcm_token_${DateTime.now().millisecondsSinceEpoch}';

      // Update FCM token in database for current user
      final user = _authService.currentUser;
      if (user != null) {
        await _authService.updateFCMToken(user.uid, _fcmToken.value);
      }

      _isInitialized.value = true;
    } catch (e) {
      print('FCM initialization error: $e');
    }
  }

  // Handle notification response
  void _onNotificationTapped(NotificationResponse response) {
    print('Local notification tapped: ${response.payload}');
    // Handle local notification tap
  }

  // Show local notification
  Future<void> showLocalNotification({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'blood_collector_channel',
      'Blood Collector Notifications',
      channelDescription: 'Notifications for blood collection requests',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
    );

    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      platformChannelSpecifics,
      payload: data?.toString(),
    );
  }

  // Send blood request notification to nearby collectors
  Future<void> sendBloodRequestNotification({
    required String requestId,
    required String patientName,
    required String bloodType,
    required String location,
    required String urgency,
    required String phone,
    required double latitude,
    required double longitude,
    required List<String> collectorTokens,
  }) async {
    try {
      // Show local notification for now
      await showLocalNotification(
        title: 'New Blood Request',
        body: '$patientName needs $bloodType blood at $location',
        data: {
          'type': 'blood_request',
          'requestId': requestId,
          'patientName': patientName,
          'bloodType': bloodType,
          'location': location,
          'urgency': urgency,
          'phone': phone,
          'latitude': latitude.toString(),
          'longitude': longitude.toString(),
        },
      );

      print('Blood request notification sent: $requestId');
    } catch (e) {
      print('Error sending blood request notification: $e');
    }
  }

  // Show blood request popup (Uber-style)
  void showBloodRequestPopup(Map<String, dynamic> requestData) {
    Get.dialog(
      BloodRequestPopup(requestData: requestData),
      barrierDismissible: false,
    );
  }
}
