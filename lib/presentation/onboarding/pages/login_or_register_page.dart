import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonhitam.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonputih.dart';
import '../widgets/page_indicator_widget.dart';

class LoginOrRegisterPage extends StatelessWidget {
  const LoginOrRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(
              'assets/images/Vector2.png',
              fit: BoxFit.cover,
              height: MediaQuery.of(context).size.height * 0.65,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, top: 10),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios,
                        color: AppColors.textPrimary, size: 24),
                      onPressed: () => Get.back(),
                    ),
                  ),
                ),
                
                const SizedBox(height: 10),
                
                Image.asset('assets/logo/logo.png', height: 60),
                
                const SizedBox(height: 30),
                
                const Text(
                  'Silakan Masuk atau Buat Akun',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                
                const Spacer(),
                
                Image.asset(
                  'assets/images/welcome_image2.png',
                  width: MediaQuery.of(context).size.width * 0.75,
                  fit: BoxFit.contain,
                ),
                
                const Spacer(),
                
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Buttonputih(
                          onPressed: () => Get.toNamed(AppRoutes.LOGIN),
                          text: 'Masuk',
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Buttonhitam(
                          onPressed: () => Get.toNamed(AppRoutes.REGISTER),
                          text: 'Buat Akun',
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      const PageIndicatorWidget(
                        currentPage: 1,
                        totalPages: 2,
                      ),
                      
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}