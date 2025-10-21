import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

// Data sources
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/file_remote_datasource.dart';

// Repositories
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/file_repository_impl.dart';

// Domain repositories
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/file_repository.dart';

// Use cases
import '../../domain/usecases/auth/sign_up_usecase.dart';
import '../../domain/usecases/auth/sign_in_usecase.dart';
import '../../domain/usecases/file/pick_image_usecase.dart';
import '../../domain/usecases/file/upload_file_usecase.dart';

// Controllers
import '../../presentation/controllers/auth_controller.dart';
import '../../presentation/controllers/language_controller.dart';
import '../../presentation/controllers/auto_language_controller.dart';
import '../../presentation/controllers/login_controller.dart';
import '../../presentation/controllers/map_controller.dart';
import '../../presentation/controllers/navigation_controller.dart';

// Services
import '../services/translation_service.dart';
import '../services/auto_translation_service.dart';
import '../services/firebase_service.dart';
import '../services/firebase_auth_service.dart';
import '../services/firebase_messaging_service.dart';
import '../services/blood_request_service.dart';
import '../services/location_service.dart';
import '../services/audio_service.dart';
import '../services/permission_service.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // External dependencies
    Get.lazyPut<SharedPreferences>(
        () => SharedPreferences.getInstance() as SharedPreferences);
    Get.lazyPut<Dio>(() => Dio());
    Get.lazyPut<ImagePicker>(() => ImagePicker());

    // Data sources
    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(dio: Get.find<Dio>()),
    );
    Get.lazyPut<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(
          sharedPreferences: Get.find<SharedPreferences>()),
    );
    Get.lazyPut<FileRemoteDataSource>(
      () => FileRemoteDataSourceImpl(dio: Get.find<Dio>()),
    );

    // Repositories
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: Get.find<AuthRemoteDataSource>(),
        localDataSource: Get.find<AuthLocalDataSource>(),
      ),
    );
    Get.lazyPut<FileRepository>(
      () => FileRepositoryImpl(
        remoteDataSource: Get.find<FileRemoteDataSource>(),
        imagePicker: Get.find<ImagePicker>(),
      ),
    );

    // Use cases
    Get.lazyPut(() => SignUpUseCase(Get.find<AuthRepository>()));
    Get.lazyPut(() => SignInUseCase(Get.find<AuthRepository>()));
    Get.lazyPut(() => PickImageUseCase(Get.find<FileRepository>()));
    Get.lazyPut(() => UploadFileUseCase(Get.find<FileRepository>()));

    // Services
    Get.lazyPut<TranslationService>(() => TranslationService());
    Get.lazyPut<AutoTranslationService>(() => AutoTranslationService());
    Get.lazyPut<FirebaseService>(() => FirebaseService());
    Get.put(FirebaseAuthService());
    Get.lazyPut<FirebaseMessagingService>(() => FirebaseMessagingService());
    Get.lazyPut<BloodRequestService>(() => BloodRequestService());
    Get.lazyPut<LocationService>(() => LocationService());
    Get.lazyPut<AudioService>(() => AudioService());
    Get.lazyPut<PermissionService>(() => PermissionService());

    // Controllers
    Get.lazyPut<AuthController>(() => AuthController());
    Get.lazyPut<LanguageController>(() => LanguageController());
    Get.lazyPut<AutoLanguageController>(() => AutoLanguageController());
    // Get.lazyPut<SignupController>(() => SignupController());
    Get.lazyPut<LoginController>(() => LoginController());
    Get.lazyPut<MapController>(() => MapController());
    Get.lazyPut<NavigationController>(() => NavigationController());
  }
}
