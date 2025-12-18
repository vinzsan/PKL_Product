import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/controllers/verify_otp_controller.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonbiru.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';

class VerifyOtpPage extends GetView<VerifyOtpController> {
  const VerifyOtpPage({super.key});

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
        'Silakan periksa email anda',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const Text(
              'Kami telah mengirimkan kode ke',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              controller.email,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: controller.formKey,
      child: Column(
        children: [
          PinCodeTextField(
            appContext: Get.context!,
            length: 4,
            keyboardType: TextInputType.number,
            animationType: AnimationType.none,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(12),
              fieldHeight: 65,
              fieldWidth: 65,
              activeFillColor: Colors.white,
              selectedFillColor: Colors.white,
              inactiveFillColor: Colors.white,
              activeColor: AppColors.textSecondary,
              selectedColor: AppColors.textSecondary,
              inactiveColor: const Color(0xFFE0E0E0),
              borderWidth: 1.5,
            ),
            enableActiveFill: true,
            cursorColor: AppColors.primary,
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
            onChanged: (value) {
              controller.otpCode.value = value;
            },
          ),
          const SizedBox(height: 32),
          Obx(() => SizedBox(
                width: double.infinity,
                height: 50,
                child: TombolBiru(
                  text: controller.isLoading.value ? "Memverifikasi..." : "Verifikasi",
                  onPressed: controller.isLoading.value ? null : controller.verifyOtp,
                  fontSize: 16,
                  borderRadius: 25,
                ),
              )),
          const SizedBox(height: 24),
          Obx(() => RichText(
                text: TextSpan(
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                  ),
                  children: [
                    if (controller.countdown.value > 0) ...[
                      const TextSpan(text: "Kirim kode lagi "),
                      TextSpan(
                        text: controller.formatTime(controller.countdown.value),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ] else ...[
                      TextSpan(
                        text: "Kirim kode lagi",
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            if (!controller.isLoading.value) {
                              controller.resendOtp();
                            }
                          },
                      ),
                    ]
                  ],
                ),
              )),
        ],
      ),
    );
  }
}