import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildLogo(),
        const SizedBox(height: 40),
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
          return const Column(
            children: [
              Icon(
                Icons.business,
                size: 40,
                color: AppColors.primary,
              ),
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
        'Buat Akun Baru',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }
}