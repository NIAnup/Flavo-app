import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/presentation/controllers/auth_controller.dart';

class LoginController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Validation methods
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // Login method
  void handleLogin() {
    if (formKey.currentState!.validate()) {
      _authController.signIn(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
    }
  }

  // Forgot password method
  void handleForgotPassword() {
    // TODO: Implement forgot password
    Get.snackbar(
      'Info',
      'Forgot password feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.primaryColor,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  // Google sign in method
  void handleGoogleSignIn() {
    // TODO: Implement Google sign in
    Get.snackbar(
      'Info',
      'Google sign in feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.primaryColor,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  // Clear all data
  void clearAllData() {
    emailController.clear();
    passwordController.clear();
  }
}
