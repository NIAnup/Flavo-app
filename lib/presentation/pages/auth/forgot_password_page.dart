import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/custom_text_field.dart';
import '../../components/wide_button.dart';
import '../../components/auto_trans_text.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/services/firebase_auth_service.dart';
import '../../../core/routes/navigation_helper.dart';
import '../../../core/utils/toast/toast.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _isLoading = false.obs;
  final FirebaseAuthService _authService = Get.find<FirebaseAuthService>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => NavigationHelper.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        title: AutoTransText(
          'Reset Password',
          style: AppTextStyle.pSemiBold.copyWith(
            color: AppColor.textColourDarkBlack(context),
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                // Header
                _buildHeader(context),

                const SizedBox(height: 40),

                // Email field
                CustomTextField(
                  controller: _emailController,
                  labelText: 'Email Address',
                  hintText: 'Enter your email address',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email address';
                    }
                    if (!GetUtils.isEmail(value)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 32),

                // Submit button
                Obx(() => WideButton(
                      text: _isLoading.value ? 'Sending...' : 'Send Reset Link',
                      onPressed:
                          _isLoading.value ? () {} : _handleResetPassword,
                      isLoading: _isLoading.value,
                    )),

                const SizedBox(height: 24),

                // Info card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColor.lightWHIT,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColor.lightGry.withOpacity(0.3),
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
                          'We will send you a password reset link to your email address',
                          style: AppTextStyle.pRegular.copyWith(
                            fontSize: 14,
                            color: AppColor.lightGry,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Back to login
                Center(
                  child: TextButton(
                    onPressed: () => NavigationHelper.toLogin(),
                    child: AutoTransText(
                      'Back to Login',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 16,
                        color: AppColor.lightGreenConstant,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Forgot Password?',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 28,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 8),
        AutoTransText(
          'Don\'t worry! Enter your email address and we\'ll send you a reset link',
          style: AppTextStyle.pRegular.copyWith(
            fontSize: 16,
            color: AppColor.lightGry,
          ),
        ),
      ],
    );
  }

  void _handleResetPassword() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {
      _isLoading.value = true;

      await _authService.resetPassword(email: _emailController.text.trim());

      CustomToast.showSuccess('Password reset link sent to your email');

      // Show success dialog
      _showSuccessDialog();
    } catch (e) {
      CustomToast.showError('Failed to send reset link: $e');
    } finally {
      _isLoading.value = false;
    }
  }

  void _showSuccessDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle,
                color: AppColor.lightGreenConstant,
                size: 64,
              ),
              const SizedBox(height: 16),
              AutoTransText(
                'Email Sent!',
                style: AppTextStyle.pBold.copyWith(
                  fontSize: 20,
                  color: AppColor.blackTextColor,
                ),
              ),
              const SizedBox(height: 8),
              AutoTransText(
                'Please check your email and follow the instructions to reset your password',
                style: AppTextStyle.pRegular.copyWith(
                  fontSize: 14,
                  color: AppColor.lightGry,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    NavigationHelper.toLogin();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.lightGreenConstant,
                    foregroundColor: AppColor.whiteColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: AutoTransText(
                    'Back to Login',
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
}
