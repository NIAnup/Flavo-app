import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import '../../components/custom_text_field.dart';
import '../../components/wide_button.dart';
import '../../components/custom_file_upload.dart';
import '../../components/auto_trans_text.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/signup_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/routes/navigation_helper.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SignupController controller = Get.put(SignupController());
    final AuthController authController = Get.find<AuthController>();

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
          'Create Account',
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
              key: controller.formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context),
                    const SizedBox(height: 32),

                    _buildPersonalInfo(context, controller),
                    const SizedBox(height: 24),
                    _buildContactInfo(context, controller),
                    const SizedBox(height: 24),
                    _buildSecurityInfo(context, controller),
                    const SizedBox(height: 24),
                    _buildFileUploads(context, controller),
                    const SizedBox(height: 32),
                    _buildSubmitButton(context, controller, authController),
                    const SizedBox(height: 24),
                    _buildFooter(context),
                    const SizedBox(height: 40), // Extra space at bottom
                  ],
                ),
              )),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Join us today',
          style: AppTextStyle.pBold.copyWith(
            fontSize: 28,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 8),
        AutoTransText(
          'Create your account to get started',
          style: AppTextStyle.pRegular.copyWith(
            fontSize: 16,
            color: AppColor.lightGry,
          ),
        ),
      ],
    );
  }

  Widget _buildPersonalInfo(BuildContext context, SignupController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Personal Information',
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 18,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                controller: controller.firstNameController,
                labelText: 'First Name',
                hintText: 'Enter your first name',
                prefixIcon: Icons.person_outline,
                validator: controller.validateFirstName,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                controller: controller.lastNameController,
                labelText: 'Last Name',
                hintText: 'Enter your last name',
                prefixIcon: Icons.person_outline,
                validator: controller.validateLastName,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContactInfo(BuildContext context, SignupController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Contact Information',
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 18,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 16),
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
          controller: controller.phoneController,
          labelText: 'Phone Number',
          hintText: 'Enter your phone number',
          prefixIcon: Icons.phone_outlined,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: controller.validatePhone,
        ),
      ],
    );
  }

  Widget _buildSecurityInfo(BuildContext context, SignupController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Security',
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 18,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: controller.passwordController,
          labelText: 'Password',
          hintText: 'Create a strong password',
          prefixIcon: Icons.lock_outline,
          obscureText: true,
          validator: controller.validatePassword,
        ),
        const SizedBox(height: 20),
        CustomTextField(
          controller: controller.confirmPasswordController,
          labelText: 'Confirm Password',
          hintText: 'Confirm your password',
          prefixIcon: Icons.lock_outline,
          obscureText: true,
          validator: controller.validateConfirmPassword,
        ),
      ],
    );
  }

  Widget _buildFileUploads(BuildContext context, SignupController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoTransText(
          'Required Documents',
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 18,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 8),
        AutoTransText(
          'Upload your documents for verification',
          style: AppTextStyle.pRegular.copyWith(
            fontSize: 14,
            color: AppColor.lightGry,
          ),
        ),
        const SizedBox(height: 16),
        Obx(() => CustomFileUpload(
              filePath: controller.profileImage,
              label: 'Profile Picture',
              hintText: 'Upload your profile picture',
              isImage: true,
              onTap: controller.pickProfileImage,
              onRemove: controller.profileImage != null
                  ? controller.removeProfileImage
                  : null,
            )),
        const SizedBox(height: 16),
        Obx(() => CustomFileUpload(
              filePath: controller.certificate,
              label: 'Certificate/Qualification',
              hintText: 'Upload your certificate or qualification',
              isImage: false,
              onTap: controller.pickCertificate,
              onRemove: controller.certificate != null
                  ? controller.removeCertificate
                  : null,
            )),
        const SizedBox(height: 16),
        Obx(() => CustomFileUpload(
              filePath: controller.identityProof,
              label: 'Identity Proof',
              hintText: 'Upload your ID card, passport, or driving license',
              isImage: true,
              onTap: controller.pickIdentityProof,
              onRemove: controller.identityProof != null
                  ? controller.removeIdentityProof
                  : null,
            )),
        const SizedBox(height: 16),
        Obx(() => CustomFileUpload(
              filePath: controller.personImage,
              label: 'Person Image',
              hintText: 'Upload a clear picture of yourself',
              isImage: true,
              onTap: controller.pickPersonImage,
              onRemove: controller.personImage != null
                  ? controller.removePersonImage
                  : null,
            )),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context, SignupController controller,
      AuthController authController) {
    return Obx(() => WideButton(
          onPressed:
              authController.isLoading.value ? () {} : controller.handleSignup,
          text: 'Create Account',
          isLoading: authController.isLoading.value,
          icon: Icons.person_add,
        ));
  }

  Widget _buildFooter(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AutoTransText(
          'Already have an account? ',
          style: AppTextStyle.pRegular.copyWith(
            color: AppColor.lightGry,
            fontSize: 16,
          ),
        ),
        GestureDetector(
          onTap: () => NavigationHelper.back(),
          child: AutoTransText(
            'Sign In',
            style: AppTextStyle.pSemiBold.copyWith(
              color: AppColor.lightGreenConstant,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
