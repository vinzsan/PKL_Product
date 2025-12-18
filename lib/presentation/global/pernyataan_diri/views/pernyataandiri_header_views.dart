import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/core/utils/theme/app_text_styles.dart';

class HeaderPernyataanDiri extends StatelessWidget {
  const HeaderPernyataanDiri({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      color: AppColors.primary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // === LOGO BOX ===
          Container(
            width: 90,
            height: 90,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white, // kotak putih
              borderRadius: BorderRadius.circular(22), // lebih rounded seperti figma
              boxShadow: [
                // Glow putih
                BoxShadow(
                  color: Colors.white.withOpacity(0.35),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
                // Shadow halus bawah
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(
              "assets/images/logo/hummasoft.png",
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height:5 ),

          // === TITLE ===
          Text(
            'Product Designer',
            style: AppTextStyles.h2.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          // === SUBTITLE ===
          Text(
            'Hummasoft - Malang - 1 day ago',
            style: AppTextStyles.body.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }
}