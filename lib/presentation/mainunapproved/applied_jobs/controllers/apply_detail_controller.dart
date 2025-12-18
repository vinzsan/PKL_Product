import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';

class ApplyDetailController extends GetxController {
  
  // Navigate to Dashboard
  void navigateToDashboard() {
    debugPrint('Navigating to Dashboard: ${AppRoutes.DASHBOARD}');
    
    // Show loading indicator
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(
          color: Colors.white,
        ),
      ),
      barrierDismissible: false,
    );
    
    // Simulate delay (optional)
    Future.delayed(const Duration(milliseconds: 500), () {
      Get.back(); // Close loading dialog
      Get.offAllNamed(AppRoutes.DASHBOARD);
    });
  }
  
  // Navigate back to Home
  void navigateToHome() {
    debugPrint('Navigating to Home: ${AppRoutes.MAIN}');
    Get.offAllNamed(AppRoutes.MAIN);
  }
  
  // Show success snackbar
  void showSuccessMessage() {
    Get.snackbar(
      'Success',
      'Application submitted successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF10B981),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      icon: const Icon(
        Icons.check_circle,
        color: Colors.white,
      ),
    );
  }
}