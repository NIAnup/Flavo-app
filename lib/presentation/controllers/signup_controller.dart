import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/presentation/controllers/auth_controller.dart';
import '../../../core/utils/validation/validation.dart';

class SignupController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // File paths
  final RxString profileImagePath = ''.obs;
  final RxString certificatePath = ''.obs;
  final RxString identityProofPath = ''.obs;
  final RxString personImagePath = ''.obs;

  // Getters
  String? get profileImage =>
      profileImagePath.value.isEmpty ? null : profileImagePath.value;
  String? get certificate =>
      certificatePath.value.isEmpty ? null : certificatePath.value;
  String? get identityProof =>
      identityProofPath.value.isEmpty ? null : identityProofPath.value;
  String? get personImage =>
      personImagePath.value.isEmpty ? null : personImagePath.value;

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Validation methods
  String? validateFirstName(String? value) {
    return Validation.notEmpty(value, 'Please enter your first name');
  }

  String? validateLastName(String? value) {
    return Validation.notEmpty(value, 'Please enter your last name');
  }

  String? validateEmail(String? value) {
    return Validation.email(value);
  }

  String? validatePhone(String? value) {
    return Validation.phoneNumber(value);
  }

  String? validatePassword(String? value) {
    return Validation.password(value);
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  // File handling methods
  Future<void> pickProfileImage() async {
    final path = await _authController.pickImage();
    if (path != null) {
      profileImagePath.value = path;
    }
  }

  void removeProfileImage() {
    profileImagePath.value = '';
  }

  Future<void> pickCertificate() async {
    final path = await _authController.pickDocument();
    if (path != null) {
      certificatePath.value = path;
    }
  }

  void removeCertificate() {
    certificatePath.value = '';
  }

  Future<void> pickIdentityProof() async {
    final path = await _authController.pickImage();
    if (path != null) {
      identityProofPath.value = path;
    }
  }

  void removeIdentityProof() {
    identityProofPath.value = '';
  }

  Future<void> pickPersonImage() async {
    final path = await _authController.pickImage();
    if (path != null) {
      personImagePath.value = path;
    }
  }

  void removePersonImage() {
    personImagePath.value = '';
  }

  // Signup method
  void handleSignup() {
    if (formKey.currentState!.validate()) {
      _authController.signUp(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        password: passwordController.text.trim(),
        profileImagePath: profileImage,
        certificatePath: certificate,
        identityProofPath: identityProof,
        personImagePath: personImage,
      );
    }
  }

  // Clear all data
  void clearAllData() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    profileImagePath.value = '';
    certificatePath.value = '';
    identityProofPath.value = '';
    personImagePath.value = '';
  }
}
