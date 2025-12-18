import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/presentation/onboarding/widgets/syarat_ketentuan_sheet.dart';

class WelcomeController extends GetxController {
  
  final isChecked = false.obs;
  final textOpacity = 1.0.obs;
  final buttonOpacity = 1.0.obs;
  
  void toggleCheckbox(bool? value) {
    isChecked.value = value ?? false;
  }

  void showSyaratKetentuan() {
    Get.bottomSheet(
      SyaratKetentuanSheet(
        onSetuju: () {
          isChecked.value = true;
          Get.back();
        },
      ),
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
    );
  }

  void navigateToLoginOrRegister() async {
    if (!isChecked.value) return;
    
    textOpacity.value = 0.0;
    buttonOpacity.value = 0.0;
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    Get.toNamed(AppRoutes.ONBOARDING2);
    
    Future.delayed(const Duration(milliseconds: 100), () {
      textOpacity.value = 1.0;
      buttonOpacity.value = 1.0;
    });
  }
}