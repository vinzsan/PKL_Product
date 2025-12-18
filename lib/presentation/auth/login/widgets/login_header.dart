import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/core/utils/theme/app_text_styles.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildLogo(),
        const SizedBox(height: 50),
        _buildTitle(),
      ],
    );
  }

  Widget _buildLogo() {
    return Center(
      child: Image.asset(
        'assets/logo/logo.png',
        height: 60,
        errorBuilder: (context, error, stackTrace) {
          return Column(
            children: [
              const Icon(
                Icons.business,
                size: 40,
                color: AppColors.primary,
              ),
              const SizedBox(height: 8),
              Text(
                'PKL Hummatech',
                style: AppTextStyles.h3.copyWith(
                  fontSize: 16,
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
    return Center(
      child: Text(
        'Masuk',
        style: AppTextStyles.h2.copyWith(
          color: AppColors.primary,
        ),
      ),
    );
  }
}