import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:file_picker/file_picker.dart';
import '../../domain/usecases/auth/sign_up_usecase.dart';
import '../../domain/usecases/auth/sign_in_usecase.dart';
import '../../domain/usecases/file/pick_image_usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../core/utils/toast/toast.dart';
import '../../core/routes/navigation_helper.dart';
import '../../core/services/firebase_auth_service.dart';
import '../../core/services/firebase_messaging_service.dart';

class AuthController extends GetxController {
  // Get dependencies using GetX
  SignUpUseCase get signUpUseCase => Get.find<SignUpUseCase>();
  SignInUseCase get signInUseCase => Get.find<SignInUseCase>();
  PickImageUseCase get pickImageUseCase => Get.find<PickImageUseCase>();
  final FirebaseAuthService _firebaseAuthService =
      Get.put(FirebaseAuthService());
  final FirebaseMessagingService _messagingService =
      Get.find<FirebaseMessagingService>();

  final RxBool isLoading = false.obs;
  final Rx<UserEntity?> currentUser = Rx<UserEntity?>(null);
  final RxBool isSignedIn = false.obs;
  final Rx<User?> firebaseUser = Rx<User?>(null);
  final Rx<Map<String, dynamic>?> userData = Rx<Map<String, dynamic>?>(null);

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
    _listenToAuthChanges();
  }

  void _checkAuthStatus() async {
    try {
      final user = _firebaseAuthService.currentUser;
      if (user != null) {
        firebaseUser.value = user;
        isSignedIn.value = true;

        // Get user data from Firestore
        final userDataFromFirestore =
            await _firebaseAuthService.getUserData(user.uid);
        userData.value = userDataFromFirestore;

        // Check if user is verified
        if (userDataFromFirestore != null &&
            userDataFromFirestore['verified'] == true) {
          NavigationHelper.toHome();
        } else {
          NavigationHelper.toWaitingApproval();
        }
      }
    } catch (e) {
      print('Error checking auth status: $e');
    }
  }

  void _listenToAuthChanges() {
    _firebaseAuthService.authStateChanges.listen((User? user) {
      firebaseUser.value = user;
      isSignedIn.value = user != null;

      if (user != null) {
        _checkAuthStatus();
      } else {
        userData.value = null;
        NavigationHelper.toLogin();
      }
    });
  }

  Future<void> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
    String? profileImagePath,
    String? certificatePath,
    String? identityProofPath,
    String? personImagePath,
  }) async {
    try {
      isLoading.value = true;

      // Use Firebase Authentication
      final userCredential = await _firebaseAuthService.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
        profileImagePath: profileImagePath,
        certificatePath: certificatePath,
        identityProofPath: identityProofPath,
        personImagePath: personImagePath,
      );

      if (userCredential?.user != null) {
        firebaseUser.value = userCredential!.user;
        isSignedIn.value = true;

        CustomToast.showSuccess(
            'Account created successfully! Please wait for admin approval.');

        // Navigate to waiting for approval page
        NavigationHelper.toWaitingApproval();
      }
    } catch (e) {
      CustomToast.showError('Sign up failed: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final userCredential = await _firebaseAuthService.signIn(
        email: email,
        password: password,
      );

      if (userCredential?.user != null) {
        firebaseUser.value = userCredential!.user;
        isSignedIn.value = true;

        // Get user data from Firestore
        final userDataFromFirestore =
            await _firebaseAuthService.getUserData(userCredential.user!.uid);
        userData.value = userDataFromFirestore;

        // Update FCM token
        if (_messagingService.isInitialized) {
          await _firebaseAuthService.updateFCMToken(
              userCredential.user!.uid, _messagingService.fcmToken);
        }

        // Check if user is verified
        if (userDataFromFirestore != null &&
            userDataFromFirestore['verified'] == true) {
          CustomToast.showSuccess('Welcome back!');
          NavigationHelper.toHome();
        } else {
          CustomToast.showSuccess(
              'Login successful! Please wait for admin approval.');
          NavigationHelper.toWaitingApproval();
        }
      }
    } catch (e) {
      CustomToast.showError('Sign in failed: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _firebaseAuthService.signOut();

      firebaseUser.value = null;
      isSignedIn.value = false;
      userData.value = null;

      CustomToast.showSuccess('Logged out successfully');
      NavigationHelper.toLogin();
    } catch (e) {
      CustomToast.showError('Sign out failed: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> pickImage({bool fromCamera = false}) async {
    try {
      return await pickImageUseCase(fromCamera: fromCamera);
    } catch (e) {
      CustomToast.showError('Failed to pick image: ${e.toString()}');
      return null;
    }
  }

  Future<String?> pickDocument() async {
    try {
      // Show options dialog for document selection
      return await _showDocumentPickerOptions();
    } catch (e) {
      CustomToast.showError('Failed to pick document: ${e.toString()}');
      return null;
    }
  }

  Future<String?> _showDocumentPickerOptions() async {
    return await Get.dialog<String>(
      AlertDialog(
        title: Text('Select Document'),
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
              subtitle: Text('Capture document with camera'),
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
    ).then((result) async {
      if (result == 'files') {
        return await _pickDocumentFromFiles();
      } else if (result == 'camera') {
        return await pickImage(fromCamera: true);
      } else if (result == 'gallery') {
        return await pickImage(fromCamera: false);
      }
      return null;
    });
  }

  Future<String?> _pickDocumentFromFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'],
      allowMultiple: false,
      withData: false,
      withReadStream: false,
    );

    if (result != null && result.files.single.path != null) {
      String filePath = result.files.single.path!;
      String fileName = result.files.single.name;
      String fileExtension = fileName.split('.').last.toLowerCase();

      // Validate file size (max 10MB)
      int fileSize = result.files.single.size;
      double fileSizeMB = fileSize / (1024 * 1024);
      if (fileSize > 10 * 1024 * 1024) {
        CustomToast.showError(
            'File size must be less than 10MB. Current size: ${fileSizeMB.toStringAsFixed(2)}MB');
        return null;
      }

      // Validate file type
      List<String> allowedExtensions = [
        'pdf',
        'doc',
        'docx',
        'jpg',
        'jpeg',
        'png'
      ];
      if (!allowedExtensions.contains(fileExtension)) {
        CustomToast.showError(
            'Please select a valid file (PDF, DOC, DOCX, JPG, PNG)');
        return null;
      }

      CustomToast.showSuccess(
          'Document selected: $fileName (${fileSizeMB.toStringAsFixed(2)}MB)');
      return filePath;
    }
    return null;
  }

  Future<List<String>> pickMultipleImages({bool fromCamera = false}) async {
    try {
      // TODO: Implement multiple image picking
      CustomToast.showInfo('Multiple image picking feature coming soon');
      return [];
    } catch (e) {
      CustomToast.showError('Failed to pick images: ${e.toString()}');
      return [];
    }
  }
}
