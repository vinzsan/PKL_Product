import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/presentation/onboarding/widgets/syarat_ketentuan_sheet.dart';

class RegisterFooter extends StatelessWidget {
  const RegisterFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildLoginLink(),
        const SizedBox(height: 12),
        _buildTermsText(),
      ],
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: 'Sudah memiliki akun? ',
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
          children: [
            TextSpan(
              text: 'Masuk',
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => Get.toNamed(AppRoutes.LOGIN),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTermsText() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Dengan membuat akun atau mendaftar, Anda menyetujui ',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
            children: [
              TextSpan(
                text: 'Syarat dan Ketentuan kami',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    final context = Get.context;
                    if (context != null) {
                      _showTermsBottomSheet(context);
                    }
                  },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showTermsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          SyaratKetentuanSheet(onSetuju: () => Navigator.of(context).pop()),
    );
  }
}
