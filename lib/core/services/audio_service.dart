import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AudioService extends GetxService {
  static AudioService get to => Get.find();

  final RxBool _isPlaying = false.obs;

  bool get isPlaying => _isPlaying.value;

  @override
  void onInit() {
    super.onInit();
    print('AudioService initialized with haptic feedback only');
  }

  /// Play notification sound for incoming requests
  Future<void> playNotificationSound() async {
    try {
      // Use haptic feedback for notification
      await HapticFeedback.heavyImpact();
      await HapticFeedback.mediumImpact();

      print('Notification haptic feedback triggered');
    } catch (e) {
      print('Error with haptic feedback: $e');
    }
  }

  /// Play success sound for accepted requests
  Future<void> playSuccessSound() async {
    try {
      // Use haptic feedback for success
      await HapticFeedback.lightImpact();
      await HapticFeedback.lightImpact();

      print('Success haptic feedback triggered');
    } catch (e) {
      print('Error with haptic feedback: $e');
    }
  }

  /// Play error sound for rejected requests
  Future<void> playErrorSound() async {
    try {
      // Use haptic feedback for error
      await HapticFeedback.heavyImpact();
      await HapticFeedback.heavyImpact();

      print('Error haptic feedback triggered');
    } catch (e) {
      print('Error with haptic feedback: $e');
    }
  }

  /// Stop any currently playing audio (no-op for haptic feedback)
  Future<void> stopAudio() async {
    // No-op for haptic feedback
    print('Stop audio called (haptic feedback only)');
  }

  /// Set audio volume (no-op for haptic feedback)
  Future<void> setVolume(double volume) async {
    // No-op for haptic feedback
    print('Set volume called (haptic feedback only): $volume');
  }

  @override
  void onClose() {
    // No cleanup needed for haptic feedback
    super.onClose();
  }
}
