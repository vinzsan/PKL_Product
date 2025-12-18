import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/controllers/reset_password_controller.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonbiru.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/shared/widgets/inputs/input_field.dart';

class ResetPasswordPage extends GetView<ResetPasswordController> {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: const Icon(
                    Icons.arrow_back_ios,
                    size: 20,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 30),
                _buildLogo(),
                const SizedBox(height: 40),
                _buildTitle(),
                const SizedBox(height: 12),
                _buildSubtitle(),
                const SizedBox(height: 40),
                _buildForm(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Center(
      child: Image.asset(
        'assets/logo/logo.png',
        height: 60,
        errorBuilder: (context, error, stackTrace) {
          return const Column(
            children: [
              Icon(Icons.business, size: 40, color: AppColors.primary),
              SizedBox(height: 8),
              Text(
                'PKL Hummatech',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTitle() {
    return const Center(
      child: Text(
        'Reset Kata Sandi',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          'Silakan ketik sesuatu yang akan\nAnda ingat',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textPrimary,
            height: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ PASSWORD FIELD
          const Text(
            'Kata sandi baru',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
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
          
          const SizedBox(height: 20),
          
          // ✅ CONFIRM PASSWORD FIELD - FIXED!
          const Text(
            'Konfirmasi kata sandi',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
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
          
          const SizedBox(height: 32),
          
          Obx(() => SizedBox(
                width: double.infinity,
                height: 50,
                child: TombolBiru(
                  text: controller.isLoading.value ? "Loading..." : "Reset",
                  onPressed: controller.isLoading.value ? null : controller.resetPassword,
                  fontSize: 16,
                  borderRadius: 25,
                ),
              )),
        ],
      ),
    );
  }
}