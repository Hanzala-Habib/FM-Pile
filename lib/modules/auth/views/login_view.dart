import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/values/app_dimens.dart';
import '../../../core/values/app_strings.dart';
import '../../../global_widgets/custom_text_field.dart';
import '../../../global_widgets/social_button.dart';
import '../controllers/auth_controller.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: DefaultTabController(
          length: 2,
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: AppDimens.marginLarge),
                Text(
                  'Find My Pile',
                  style: AppTextStyles.headline1.copyWith(fontSize: 32),
                ),
                const SizedBox(height: AppDimens.marginLarge),

                // Tabs
                TabBar(
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: AppColors.primary,
                  indicatorWeight: 3,
                  labelStyle: AppTextStyles.tabLabel,
                  tabs: const [
                    Tab(text: 'Sign In'),
                    Tab(text: 'Sign Up'),
                  ],
                ),
                const SizedBox(height: AppDimens.marginLarge),

                // Tab Views
                Expanded(
                  child: TabBarView(
                    children: [_buildSignInForm(), _buildSignUpForm(context)],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignInForm() {
    return SingleChildScrollView(
      child: Form(
        key: controller.formKey,
        child: Column(
          children: [
            CustomTextField(
              label: AppStrings.emailHint,
              controller: controller.emailController,
              validator: (val) =>
                  GetUtils.isEmail(val ?? '') ? null : 'Invalid Email',
            ),
            CustomTextField(
              label: AppStrings.passwordHint,
              controller: controller.passwordController,
              obscureText: true,
              validator: (val) => (val?.length ?? 0) > 5 ? null : 'Min 6 chars',
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'Forgot password?',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
            ),
            const SizedBox(height: AppDimens.marginMedium),

            Obx(
              () => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: controller.login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
            ),

            const SizedBox(height: AppDimens.marginLarge),
            const Text(
              'or continue with',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: AppDimens.marginMedium),

            SocialButton(
              text: 'Continue with Google',
              iconData: Icons.g_mobiledata, // Fallback icon
              onPressed: () {},
            ),
            SocialButton(
              text: 'Continue with Facebook',
              iconData: Icons.facebook,
              color: const Color(0xFF1877F2),
              textColor: Colors.white,
              onPressed: () {},
            ),

            const SizedBox(height: AppDimens.marginLarge),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(color: Colors.grey, fontSize: 12),
                children: [
                  const TextSpan(text: 'By tapping Sign In you agree to our '),
                  TextSpan(
                    text: 'Terms of Use',
                    style: TextStyle(color: AppColors.primary),
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.marginMedium),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Don't have an account? ",
                  style: TextStyle(color: Colors.grey),
                ),
                GestureDetector(
                  onTap: () {
                    // Switch tab logic if needed, or just let user tap tab
                  },
                  child: Text(
                    "Sign Up",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignUpForm(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: controller.signUpFormKey,
        child: Column(
          children: [
            CustomTextField(
              label: 'Full Name',
              controller: controller.nameController,
              validator: (val) =>
                  (val?.length ?? 0) > 2 ? null : 'Name too short',
            ),
            CustomTextField(
              label: 'Email or Phone Number',
              controller: controller.signUpEmailController,
              validator: (val) =>
                  (val?.isNotEmpty ?? false) ? null : 'Required',
            ),
            CustomTextField(
              label: AppStrings.passwordHint,
              controller: controller.signUpPasswordController,
              obscureText: true,
              validator: (val) => (val?.length ?? 0) > 5 ? null : 'Min 6 chars',
            ),

            const SizedBox(height: AppDimens.marginMedium),

            // Role Selection
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'I want to join as:',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Obx(
              () => Wrap(
                spacing: 12,
                children: controller.roles.map((role) {
                  final isSelected = controller.selectedRole.value == role;
                  return ChoiceChip(
                    label: Text(role),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                    onSelected: (selected) {
                      if (selected) controller.selectedRole.value = role;
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: AppDimens.marginLarge),

            Obx(
              () => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: controller.signUp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
            ),

            const SizedBox(height: AppDimens.marginLarge),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account? ",
                  style: TextStyle(color: Colors.grey),
                ),
                GestureDetector(
                  onTap: () {
                    // Navigate back to sign in tab (logic via DefaultTabController can be tricky programmatically without a controller,
                    // but user can just tap the tab)
                    DefaultTabController.of(context).animateTo(0);
                  },
                  child: Text(
                    "Sign In",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.marginLarge),
          ],
        ),
      ),
    );
  }
}
