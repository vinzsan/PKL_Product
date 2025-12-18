import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/presentation/auth/register/controllers/register_controller.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonbiru.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/googlebutton.dart';
import 'package:pkl_hummatech/shared/widgets/inputs/input_field.dart';

class RegisterFormFields extends StatelessWidget {
  final RegisterController controller;

  const RegisterFormFields({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEmailField(),
          const SizedBox(height: 20),
          _buildPasswordField(),
          const SizedBox(height: 20),
          _buildConfirmPasswordField(),
          const SizedBox(height: 16),
          _buildTermsCheckbox(),
          const SizedBox(height: 32),
          _buildRegisterButton(),
          const SizedBox(height: 24),
          _buildDivider(),
          const SizedBox(height: 24),
          _buildGoogleButton(),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        InputField(
          hint: 'example@gmail.com',
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
          validator: controller.validateEmail,
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Buat kata sandi',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        // ✅ FIX: Gunakan obscurePassword untuk field password
        Obx(() => InputField(
              hint: 'harus terdiri dari 8 karakter',
              controller: controller.passwordController,
              obscureText: controller.obscurePassword.value,
              suffixIcon: IconButton(
                icon: Icon(
                  controller.obscurePassword.value
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                onPressed: controller.togglePasswordVisibility,
              ),
              validator: controller.validatePassword,
            )),
      ],
    );
  }

  Widget _buildConfirmPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Konfirmasi kata sandi',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        // ✅ FIX: Gunakan obscureConfirmPassword untuk field konfirmasi
        Obx(() => InputField(
              hint: 'Ulangi kata sandi',
              controller: controller.confirmPasswordController,
              obscureText: controller.obscureConfirmPassword.value, // ✅ CHANGED!
              suffixIcon: IconButton(
                icon: Icon(
                  controller.obscureConfirmPassword.value // ✅ CHANGED!
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                onPressed: controller.toggleConfirmPasswordVisibility, // ✅ CHANGED!
              ),
              validator: controller.validateConfirmPassword,
            )),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    return Obx(() => Row(
          children: [
            SizedBox(
              height: 20,
              width: 20,
              child: Checkbox(
                value: controller.acceptTerms.value,
                activeColor: AppColors.primary,
                shape: const CircleBorder(),
                onChanged: controller.toggleAcceptTerms,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Ingatkan Saya',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ));
  }

  Widget _buildRegisterButton() {
    return Obx(() => SizedBox(
          width: double.infinity,
          height: 50,
          child: TombolBiru(
            text: controller.isLoading.value ? "Loading..." : "Buat Akun",
            onPressed: (controller.isLoading.value || !controller.acceptTerms.value)
                ? null
                : controller.register,
            fontSize: 16,
            borderRadius: 25,
          ),
        ));
  }

  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(
          child: Divider(
            thickness: 1,
            color: AppColors.textSecondary,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Atau",
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            thickness: 1,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildGoogleButton() {
    return Center(
      child: GoogleButton(
        onPressed: () {
          // TODO: Implement Google Sign In
        },
        height: 52,
        width: 92,
      ),
    );
  }
}