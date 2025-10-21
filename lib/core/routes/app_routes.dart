import 'package:get/get.dart';
import 'package:myapp/presentation/components/custom_bottom_navigation.dart';
import 'route_names.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/auth/signup_page.dart';
import '../../presentation/pages/auth/forgot_password_page.dart';
import '../../presentation/pages/auth/waiting_for_approval_page.dart';
import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/map/map_home_screen.dart';
import '../../presentation/pages/driver/driver_dashboard_screen.dart';
import '../../presentation/pages/permissions/permission_request_screen.dart';
import '../../presentation/pages/book/book_page.dart';
import '../../presentation/pages/earnings/earnings_page.dart';
import '../../presentation/pages/settings/settings_page.dart';

class AppRoutes {
  static List<GetPage> routes = [
    GetPage(
      name: RouteNames.login,
      page: () => const LoginPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.customBottomNavigation,
      page: () => CustomBottomNavigation(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.signup,
      page: () => const SignupPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.forgotPassword,
      page: () => const ForgotPasswordPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.waitingApproval,
      page: () => const WaitingForApprovalPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.home,
      page: () => const HomePage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.mapHome,
      page: () => const MapHomeScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.driverDashboard,
      page: () => const DriverDashboardScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.permissionRequest,
      page: () => const PermissionRequestScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.book,
      page: () => const BookPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.earnings,
      page: () => const EarningsPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.settings,
      page: () => const SettingsPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}
