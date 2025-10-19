import 'package:get/get.dart';
import '../../domain/usecases/auth/sign_up_usecase.dart';
import '../../domain/usecases/auth/sign_in_usecase.dart';
import '../../domain/usecases/file/pick_image_usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../core/utils/toast/toast.dart';
import '../../core/routes/navigation_helper.dart';

class AuthController extends GetxController {
  // Get dependencies using GetX
  SignUpUseCase get signUpUseCase => Get.find<SignUpUseCase>();
  SignInUseCase get signInUseCase => Get.find<SignInUseCase>();
  PickImageUseCase get pickImageUseCase => Get.find<PickImageUseCase>();

  final RxBool isLoading = false.obs;
  final Rx<UserEntity?> currentUser = Rx<UserEntity?>(null);
  final RxBool isSignedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  void _checkAuthStatus() async {
    try {
      // TODO: Implement check auth status
      // final user = await getCurrentUserUseCase();
      // if (user != null) {
      //   currentUser.value = user;
      //   isSignedIn.value = true;
      // }
    } catch (e) {
      print('Error checking auth status: $e');
    }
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

      final user = await signUpUseCase(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
        profileImagePath: profileImagePath,
        certificatePath: certificatePath,
        identityProofPath: identityProofPath,
        personImagePath: personImagePath,
      );

      currentUser.value = user;
      isSignedIn.value = true;

      CustomToast.showSuccess('Account created successfully!');

      // Navigate to home page
      NavigationHelper.toHome();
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

      final user = await signInUseCase(
        email: email,
        password: password,
      );

      currentUser.value = user;
      isSignedIn.value = true;

      CustomToast.showSuccess('Welcome back!');

      // Navigate to home page
      NavigationHelper.toHome();
    } catch (e) {
      CustomToast.showError('Sign in failed: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      isLoading.value = true;

      // TODO: Implement sign out
      // await signOutUseCase();

      currentUser.value = null;
      isSignedIn.value = false;

      CustomToast.showSuccess('Signed out successfully');

      // Navigate to login page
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
      // TODO: Implement document picking
      CustomToast.showInfo('Document picking feature coming soon');
      return null;
    } catch (e) {
      CustomToast.showError('Failed to pick document: ${e.toString()}');
      return null;
    }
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
