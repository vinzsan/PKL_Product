import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import '../controllers/change_password_controller.dart';
import '../widgets/password_input_field_widget.dart';
import '../widgets/confirm_button_widget.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChangePasswordController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => Get.back(),
        ),
        title: Image.asset(
          'assets/images/logo/logo.png',
          height: 40,
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'PKL Hummatech',
              style: TextStyle(color: AppColors.primary),
            );
          },
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Title Section
                const Center(
                  child: Text(
                    'Ganti Kata Sandi?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Subtitle
                const Center(
                  child: Text(
                    'Silakan masukkan kata sandi\nsebelumnya dan terbaru!',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),

                // Old Password Field
                Obx(() => PasswordInputFieldWidget(
                      label: 'Kata Sandi Lama',
                      controller: controller.oldPasswordController,
                      hintText: 'Masukkan kata sandi lama',
                      obscureText: controller.obscureOldPassword.value,
                      onToggleVisibility: controller.toggleOldPasswordVisibility,
                    )),
                const SizedBox(height: 8),

                // Forgot Password Link
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: controller.navigateToForgotPassword,
                    child: const Text(
                      'Lupa kata sandi?',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // New Password Field
                Obx(() => PasswordInputFieldWidget(
                      label: 'Kata Sandi Baru',
                      controller: controller.newPasswordController,
                      hintText: 'Masukkan kata sandi baru',
                      obscureText: controller.obscureNewPassword.value,
                      onToggleVisibility: controller.toggleNewPasswordVisibility,
                    )),
                const SizedBox(height: 20),

                // Confirm Password Field
                Obx(() => PasswordInputFieldWidget(
                      label: 'Konfirmasi Kata Sandi Baru',
                      controller: controller.confirmPasswordController,
                      hintText: 'Ulangi kata sandi baru',
                      obscureText: controller.obscureConfirmPassword.value,
                      onToggleVisibility:
                          controller.toggleConfirmPasswordVisibility,
                    )),
                const SizedBox(height: 40),

                // Confirm Button
                Obx(() => ConfirmButtonWidget(
                      text: controller.isLoading.value
                          ? 'Memproses...'
                          : 'Konfirmasi',
                      onPressed: controller.isLoading.value
                          ? () {}
                          : controller.changePassword,
                      isLoading: controller.isLoading.value,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}