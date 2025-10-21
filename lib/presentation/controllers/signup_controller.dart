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
    // Show options for profile image
    final result = await _showImagePickerOptions('Profile Picture');
    if (result == 'camera') {
      final path = await _authController.pickImage(fromCamera: true);
      if (path != null) {
        profileImagePath.value = path;
      }
    } else if (result == 'gallery') {
      final path = await _authController.pickImage(fromCamera: false);
      if (path != null) {
        profileImagePath.value = path;
      }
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
    // Show options for identity proof (can be image or document)
    final result = await _showDocumentPickerOptions('Identity Proof');
    if (result == 'files') {
      final path = await _authController.pickDocument();
      if (path != null) {
        identityProofPath.value = path;
      }
    } else if (result == 'camera') {
      final path = await _authController.pickImage(fromCamera: true);
      if (path != null) {
        identityProofPath.value = path;
      }
    } else if (result == 'gallery') {
      final path = await _authController.pickImage(fromCamera: false);
      if (path != null) {
        identityProofPath.value = path;
      }
    }
  }

  Future<String?> _showDocumentPickerOptions(String title) async {
    return await Get.dialog<String>(
      AlertDialog(
        title: Text('Select $title'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.folder),
              title: Text('From Files'),
              subtitle: Text('Pick from device storage'),
              onTap: () {
                Get.back(result: 'files');
              },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Take Photo'),
              subtitle: Text('Capture with camera'),
              onTap: () {
                Get.back(result: 'camera');
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('From Gallery'),
              subtitle: Text('Select from photo gallery'),
              onTap: () {
                Get.back(result: 'gallery');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void removeIdentityProof() {
    identityProofPath.value = '';
  }

  Future<void> pickPersonImage() async {
    // Show options for person image
    final result = await _showImagePickerOptions('Person Image');
    if (result == 'camera') {
      final path = await _authController.pickImage(fromCamera: true);
      if (path != null) {
        personImagePath.value = path;
      }
    } else if (result == 'gallery') {
      final path = await _authController.pickImage(fromCamera: false);
      if (path != null) {
        personImagePath.value = path;
      }
    }
  }

  Future<String?> _showImagePickerOptions(String title) async {
    return await Get.dialog<String>(
      AlertDialog(
        title: Text('Select $title'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Take Photo'),
              subtitle: Text('Capture with camera'),
              onTap: () {
                Get.back(result: 'camera');
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('From Gallery'),
              subtitle: Text('Select from photo gallery'),
              onTap: () {
                Get.back(result: 'gallery');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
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
