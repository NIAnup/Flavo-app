import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/custom_text_field.dart';
import '../../components/wide_button.dart';
import '../../components/auto_trans_text.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/login_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/routes/navigation_helper.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.find<LoginController>();
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColor.backgroundColor(context),
      body: Form(
        key: controller.formKey,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              _buildHeader(context),
              const SizedBox(height: 40),
              // Expanded(
              // child:

              _buildForm(context, controller, authController),
              const SizedBox(height: 32),
              _buildFooter(context, controller),
              const SizedBox(height: 40), // Extra space at bottom

              // ),
            ],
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
          'Welcome back',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 32,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 8),
        AutoTransText(
          'Sign in to continue to your account',
          style: AppTextStyle.pRegular.copyWith(
            fontSize: 16,
            color: AppColor.lightGry,
          ),
        ),
      ],
    );
  }

  Widget _buildForm(BuildContext context, LoginController controller,
      AuthController authController) {
    return Column(
      children: [
        CustomTextField(
          controller: controller.emailController,
          labelText: 'Email Address',
          hintText: 'Enter your email',
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: controller.validateEmail,
        ),
        const SizedBox(height: 20),
        CustomTextField(
          controller: controller.passwordController,
          labelText: 'Password',
          hintText: 'Enter your password',
          prefixIcon: Icons.lock_outline,
          obscureText: true,
          validator: controller.validatePassword,
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: controller.handleForgotPassword,
            child: AutoTransText(
              'Forgot Password?',
              style: AppTextStyle.pSemiBold.copyWith(
                color: AppColor.lightGreenConstant,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Obx(() => WideButton(
              onPressed: authController.isLoading.value
                  ? () {}
                  : controller.handleLogin,
              text: 'Sign In',
              isLoading: authController.isLoading.value,
              icon: Icons.arrow_forward,
            )),
      ],
    );
  }

  Widget _buildFooter(BuildContext context, LoginController controller) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 1,
                color: AppColor.lightGrey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AutoTransText(
                'OR',
                style: AppTextStyle.pRegular.copyWith(
                  color: AppColor.lightGry,
                  fontSize: 14,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 1,
                color: AppColor.lightGry,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        WideButton(
          onPressed: controller.handleGoogleSignIn,
          text: 'Continue with Google',
          isOutlined: true,
          icon: Icons.g_mobiledata,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AutoTransText(
              "Don't have an account? ",
              style: AppTextStyle.pRegular.copyWith(
                color: AppColor.lightGry,
                fontSize: 16,
              ),
            ),
            GestureDetector(
              onTap: () => NavigationHelper.toSignup(),
              child: AutoTransText(
                'Sign Up',
                style: AppTextStyle.pSemiBold.copyWith(
                  color: AppColor.lightGreenConstant,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
