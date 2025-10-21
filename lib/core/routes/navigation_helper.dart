import 'package:get/get.dart';
import 'route_names.dart';

class NavigationHelper {
  static void toLogin() => Get.toNamed(RouteNames.login);
  static void toSignup() => Get.toNamed(RouteNames.signup);
  static void toForgotPassword() => Get.toNamed(RouteNames.forgotPassword);
  static void toResetPassword() => Get.toNamed(RouteNames.resetPassword);
  static void toWaitingApproval() => Get.offAllNamed(RouteNames.waitingApproval);

  // Main App Navigation
  static void toHome() => Get.offAllNamed(RouteNames.home);
  static void toBottomNavigation() =>
      Get.offAllNamed(RouteNames.customBottomNavigation);
  static void toMapHome() => Get.toNamed(RouteNames.mapHome);
  static void toDriverDashboard() => Get.toNamed(RouteNames.driverDashboard);
  static void toDashboard() => Get.toNamed(RouteNames.dashboard);
  static void toProfile() => Get.toNamed(RouteNames.profile);
  static void toSettings() => Get.toNamed(RouteNames.settings);
  static void toNotifications() => Get.toNamed(RouteNames.notifications);

  // Blood Donation Navigation
  static void toBloodRequest() => Get.toNamed(RouteNames.bloodRequest);
  static void toBloodDonation() => Get.toNamed(RouteNames.bloodDonation);
  static void toFindDonors() => Get.toNamed(RouteNames.findDonors);
  static void toDonationHistory() => Get.toNamed(RouteNames.donationHistory);
  static void toRequestHistory() => Get.toNamed(RouteNames.requestHistory);

  // Profile & Settings Navigation
  static void toEditProfile() => Get.toNamed(RouteNames.editProfile);
  static void toChangePassword() => Get.toNamed(RouteNames.changePassword);
  static void toPrivacySettings() => Get.toNamed(RouteNames.privacySettings);
  static void toNotificationSettings() =>
      Get.toNamed(RouteNames.notificationSettings);

  // Help & Support Navigation
  static void toHelp() => Get.toNamed(RouteNames.help);
  static void toContactUs() => Get.toNamed(RouteNames.contactUs);
  static void toAbout() => Get.toNamed(RouteNames.about);
  static void toTermsOfService() => Get.toNamed(RouteNames.termsOfService);
  static void toPrivacyPolicy() => Get.toNamed(RouteNames.privacyPolicy);

  // Onboarding Navigation
  static void toOnboarding() => Get.toNamed(RouteNames.onboarding);
  static void toWelcome() => Get.toNamed(RouteNames.welcome);

  // Error Navigation
  static void toNotFound() => Get.toNamed(RouteNames.notFound);
  static void toMaintenance() => Get.toNamed(RouteNames.maintenance);

  // Utility Navigation
  static void toImagePreview(String imagePath) =>
      Get.toNamed(RouteNames.imagePreview, arguments: imagePath);
  static void toDocumentViewer(String documentPath) =>
      Get.toNamed(RouteNames.documentViewer, arguments: documentPath);
  static void toMapView(Map<String, dynamic>? arguments) =>
      Get.toNamed(RouteNames.mapView, arguments: arguments);

  // Back Navigation
  static void back([dynamic result]) => Get.back(result: result);

  // Replace Navigation
  static void off(String routeName, {dynamic arguments}) =>
      Get.offNamed(routeName, arguments: arguments);

  // Replace All Navigation
  static void offAll(String routeName, {dynamic arguments}) =>
      Get.offAllNamed(routeName, arguments: arguments);

  // Utility Methods
  static bool canPop() => Get.currentRoute.isNotEmpty;
  static void popUntil(String routeName) =>
      Get.until((route) => route.settings.name == routeName);

  // Get Current Route Info
  static String getCurrentRoute() => Get.routing.current;
  static String getPreviousRoute() => Get.routing.previous;
  static bool isRouteExists(String routeName) =>
      Get.routing.current.contains(routeName);

  // Arguments Helper
  static T? getArguments<T>() => Get.arguments as T?;
  static Map<String, dynamic>? getParameters() => Get.parameters;
}
