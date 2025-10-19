import 'package:flutter/material.dart';
import 'device.dart';

class DeviceWrapper extends StatelessWidget {
  final Widget child;

  const DeviceWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // Ensure Device is always initialized
    try {
      Device.init(context);
    } catch (e) {
      // Device already initialized or error occurred
      print('Device initialization error: $e');
    }

    return child;
  }
}
