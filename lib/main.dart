import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/core/utils/screen_size/device.dart';
import 'package:myapp/core/utils/screen_size/device_wrapper.dart';
import 'package:myapp/core/utils/screen_size/screen_size_ext.dart';
import 'package:myapp/core/bindings/app_bindings.dart';
import 'package:myapp/core/routes/app_routes.dart';
import 'package:myapp/core/routes/route_names.dart';
import 'package:myapp/core/routes/navigation_helper.dart';
import 'package:myapp/core/theme/app_colors.dart';
import 'package:myapp/presentation/controllers/auth_controller.dart';
import 'package:myapp/presentation/components/auto_trans_text.dart';
import 'package:myapp/presentation/components/language_selector.dart';
import 'package:myapp/core/style/text_style.dart';
import 'package:myapp/core/services/firebase_messaging_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Initialize Firebase Messaging Service
  Get.put(FirebaseMessagingService());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blood Collector App',
      theme: AppColor.lightTheme,
      darkTheme: AppColor.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: RouteNames.login,
      getPages: AppRoutes.routes,
      initialBinding: AppBindings(),
      home: DeviceWrapper(
        child: const SplashScreen(),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  void _checkAuthStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    final authController = Get.find<AuthController>();
    if (authController.isSignedIn.value) {
      NavigationHelper.toHome();
    } else {
      NavigationHelper.toLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.lightGreenConstant,
      floatingActionButton: FloatingActionButton(
        heroTag: "splash_language_fab",
        onPressed: () => _showLanguageSelector(context),
        backgroundColor: AppColor.whiteColor,
        child: Icon(
          Icons.language,
          color: AppColor.lightGreenConstant,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: AppColor.whiteColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Icon(
                Icons.bloodtype,
                size: 60,
                color: AppColor.lightGreenConstant,
              ),
            ),
            const SizedBox(height: 30),
            AutoTransText(
              'Blood Collector',
              style: AppTextStyle.pBold.copyWith(
                fontSize: 28.sp,
                color: AppColor.whiteColor,
              ),
            ),
            const SizedBox(height: 10),
            AutoTransText(
              'Connecting Lives Through Blood',
              style: AppTextStyle.pRegular.copyWith(
                fontSize: 16.sp,
                color: AppColor.whiteColor.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 50),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColor.whiteColor),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: LanguageSelector(showAsDialog: false),
      ),
    );
  }
}
