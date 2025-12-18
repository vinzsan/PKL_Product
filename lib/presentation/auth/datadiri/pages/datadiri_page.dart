import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/core/utils/theme/app_text_styles.dart';
import '../controllers/datadiri_controller.dart';
import '../widgets/datadiri1_widget.dart';
import '../widgets/datadiri2_widget.dart';
import '../widgets/upfoto_widget.dart';
import '../widgets/upcv_widget.dart';
import '../widgets/timeline_widget.dart';

class DatadiriPage extends StatelessWidget {
  DatadiriPage({super.key});

  final controller = Get.put(DatadiriController());

  Widget _buildStepWidget() {
    return Obx(() {
      switch (controller.currentStep.value) {
        case 0:
          return Datadiri1Widget();
        case 1:
          return Datadiri2Widget();
        case 2:
          return Form(
            key: controller.formKeyUpfoto,
            child: Column(
              children: [
                UpfotoWidget(),
                const SizedBox(height: 20),
                Text(
                  "Upload Foto Diri Dan CV Anda",
                  style: AppTextStyles.h3.copyWith(
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 20),
                UpcvWidget(),
              ],
            ),
          );
        default:
          return const Center(child: Text("Step tidak ditemukan"));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppColors.surface,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.textPrimary,
                          size: 22,
                        ),
                        onPressed: controller.prevStep,
                      ),
                      const Spacer(),
                      Image.asset(
                        'assets/logo/logo.png',
                        height: 50,
                        errorBuilder: (context, error, stackTrace) {
                          return Text(
                            'PKL Hummatech',
                            style: AppTextStyles.h3.copyWith(
                              fontSize: 18,
                              color: AppColors.primary,
                            ),
                          );
                        },
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  Text(
                    'Data Pribadi',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.h2.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Silakan lengkapi data diri anda!',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  Obx(() => TimelineWidget(
                        currentStep: controller.currentStep.value,
                        totalSteps: controller.totalSteps,
                      )),
                ],
              ),
            ),
            
            Container(
              height: 1,
              color: AppColors.textSecondary.withOpacity(0.2),
            ),
            
            Expanded(
              child: Container(
                color: AppColors.surface,
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOut,
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.1, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: _buildStepWidget(),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Text(
                        '*Pastikan sudah terisi dengan benar!',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Button with proper width
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Obx(() {
                          String buttonText;
                          if (controller.currentStep.value < controller.totalSteps - 1) {
                            buttonText = controller.isSubmitting.value 
                                ? 'Memproses...' 
                                : 'Lanjut';
                          } else {
                            buttonText = controller.isSubmitting.value 
                                ? 'Menyimpan...' 
                                : 'Simpan';
                          }
                          
                          return ElevatedButton(
                            onPressed: controller.isSubmitting.value 
                                ? null 
                                : controller.nextStep,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              disabledBackgroundColor: AppColors.primary.withOpacity(0.6),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              buttonText,
                              style: AppTextStyles.button,
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}