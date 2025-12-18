import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonputih.dart';
import '../controllers/welcome_controller.dart';
import '../widgets/page_indicator_widget.dart';

class WelcomePage extends StatelessWidget {
  WelcomePage({super.key});

  final controller = Get.put(WelcomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Vector
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(
              'assets/images/Vector.png',
              fit: BoxFit.cover,
              height: MediaQuery.of(context).size.height * 0.65,
            ),
          ),

          // Main Content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                
                // Logo PKL Hummatech - lebih ke atas
                Obx(() => AnimatedOpacity(
                      opacity: controller.textOpacity.value,
                      duration: const Duration(milliseconds: 500),
                      child: Image.asset(
                        'assets/logo/logo.png',
                        height: 60,
                      ),
                    )),
                
                const SizedBox(height: 30),
                
                // Text Selamat Datang - sesuai Figma
                Obx(() => AnimatedOpacity(
                      opacity: controller.textOpacity.value,
                      duration: const Duration(milliseconds: 500),
                      child: const Text(
                        'Selamat Datang di PKL Hummatech',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    )),
                
                const SizedBox(height: 10),
                
                // Subtitle - sesuai Figma
                Obx(() => AnimatedOpacity(
                      opacity: controller.textOpacity.value,
                      duration: const Duration(milliseconds: 500),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          'Tingkatkan pengalaman dan keterampilan dengan\nmagang di Hummatech.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    )),
                
                const Spacer(),
                
                // Gambar Komputer - ukuran dan posisi sesuai Figma
                Image.asset(
                  'assets/images/welcome_image.png',
                  width: MediaQuery.of(context).size.width * 0.75,
                  fit: BoxFit.contain,
                ),
                
                const Spacer(),
                
                // Bottom Section dengan background biru
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Checkbox & Syarat Ketentuan
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Obx(() => Checkbox(
                                value: controller.isChecked.value,
                                activeColor: Colors.white,
                                checkColor: AppColors.primary,
                                shape: const CircleBorder(),
                                side: const BorderSide(color: Colors.white, width: 2),
                                onChanged: controller.toggleCheckbox,
                              )),
                          Flexible(
                            child: RichText(
                              text: TextSpan(
                                text: 'Menyetujui semua ',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.white,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'syarat dan ketentuan',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.white,
                                      decoration: TextDecoration.underline,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = controller.showSyaratKetentuan,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Button Mulai
                      Obx(() => AnimatedOpacity(
                            opacity: controller.buttonOpacity.value,
                            duration: const Duration(milliseconds: 300),
                            child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: Buttonputih(
                                onPressed: controller.isChecked.value
                                    ? controller.navigateToLoginOrRegister
                                    : null,
                                text: 'Mulai',
                              ),
                            ),
                          )),
                      
                      const SizedBox(height: 20),
                      
                      // Page Indicator
                      PageIndicatorWidget(
                        currentPage: 0,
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