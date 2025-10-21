import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../../components/auto_trans_text.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/services/firebase_auth_service.dart';
import '../../../core/routes/navigation_helper.dart';

class WaitingForApprovalPage extends StatefulWidget {
  const WaitingForApprovalPage({super.key});

  @override
  State<WaitingForApprovalPage> createState() => _WaitingForApprovalPageState();
}

class _WaitingForApprovalPageState extends State<WaitingForApprovalPage> {
  final FirebaseAuthService _authService = Get.put(FirebaseAuthService());
  late Stream<Map<String, dynamic>?> _userDataStream;

  @override
  void initState() {
    super.initState();
    _startListeningForApproval();
  }

  void _startListeningForApproval() {
    final user = _authService.currentUser;
    if (user != null) {
      _userDataStream = _authService.streamUserData(user.uid);
      _userDataStream.listen((userData) {
        if (userData != null && userData['verified'] == true) {
          // User is approved, navigate to home
          NavigationHelper.toHome();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animation
              Container(
                height: 200,
                width: 200,
                child: Lottie.asset(
                  'assets/lottie/loading.json',
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 40),

              // Title
              AutoTransText(
                'Waiting for Approval',
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 28,
                  color: AppColor.blackTextColor,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              // Subtitle
              AutoTransText(
                'Your account is being reviewed by our admin team',
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 16,
                  color: AppColor.lightGry,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              AutoTransText(
                'You will be notified once your account is approved',
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 14,
                  color: AppColor.lightGry,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // Status card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColor.lightWHIT,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColor.lightGry.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.pending_actions,
                      color: AppColor.orangeColor,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    AutoTransText(
                      'Account Status: Pending',
                      style: AppTextStyle.pBold.copyWith(
                        fontSize: 16,
                        color: AppColor.orangeColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AutoTransText(
                      'We are reviewing your documents and qualifications',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 14,
                        color: AppColor.lightGry,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Info section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColor.lightGreenConstant.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColor.lightGreenConstant,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AutoTransText(
                        'You will receive a notification when your account is approved',
                        style: AppTextStyle.pRegular.copyWith(
                          fontSize: 14,
                          color: AppColor.lightGreenConstant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Logout button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _handleLogout(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColor.redColor,
                    side: BorderSide(color: AppColor.redColor),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: AutoTransText(
                    'Logout',
                    style: AppTextStyle.pBold.copyWith(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleLogout() async {
    try {
      await _authService.signOut();
      NavigationHelper.toLogin();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to logout: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.redColor,
        colorText: AppColor.whiteColor,
      );
    }
  }
}
