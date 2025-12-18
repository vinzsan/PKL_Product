import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';

class GoogleButton extends StatelessWidget {
  final VoidCallback onPressed;
  final double height;
  final double width;
  final String assetPath;

  const GoogleButton({
    super.key,
    required this.onPressed,
    this.height = 52,
    this.width = 92,
    this.assetPath = 'assets/logo/google.jpeg',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.surface,
          elevation: 2,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Image.asset(assetPath, width: 24, height: 24),
      ),
    );
  }
}