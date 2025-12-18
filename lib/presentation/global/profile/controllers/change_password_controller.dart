import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/services/auth_service.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';

class ChangePasswordController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  
  // Text Controllers
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Observable states
  final obscureOldPassword = true.obs;
  final obscureNewPassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final isLoading = false.obs;

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void toggleOldPasswordVisibility() {
    obscureOldPassword.value = !obscureOldPassword.value;
  }

  void toggleNewPasswordVisibility() {
    obscureNewPassword.value = !obscureNewPassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void navigateToForgotPassword() {
    Get.toNamed(AppRoutes.FORGOT_PASSWORD);
  }

  /// ✅ VALIDATE INPUT
  String? _validateInput() {
    if (oldPasswordController.text.isEmpty) {
      return 'Masukan kata sandi lama';
    }

    if (newPasswordController.text.isEmpty) {
      return 'Masukan kata sandi baru';
    }

    if (newPasswordController.text.length < 8) {
      return 'Kata sandi minimal 8 karakter';
    }

    if (confirmPasswordController.text.isEmpty) {
      return 'Konfirmasi kata sandi baru';
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      return 'Kata sandi baru tidak sama';
    }

    if (oldPasswordController.text == newPasswordController.text) {
      return 'Kata sandi baru harus berbeda dengan yang lama';
    }

    return null;
  }

  /// ✅ CHANGE PASSWORD - FULL API INTEGRATION
  Future<void> changePassword() async {
    // Validation
    final validationError = _validateInput();
    if (validationError != null) {
      Get.snackbar(
        '⚠️ Peringatan',
        validationError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
      );
      return;
    }

    isLoading.value = true;

    try {
      print('');
      print('🔐 ═══════════════════════════════════════════');
      print('🔐 CHANGE PASSWORD PROCESS STARTED');
      print('🔐 ═══════════════════════════════════════════');
      
      // ✅ CALL API
      final response = await _authService.changePassword(
        oldPassword: oldPasswordController.text,
        newPassword: newPasswordController.text,
        newPasswordConfirmation: confirmPasswordController.text,
      );

      print('📥 API Response received');
      print('   Success: ${response.success}');
      print('   Message: ${response.message}');
      
      // ✅ CHECK SUCCESS
      if (response.success) {
        print('✅ Password changed successfully!');
        
        // Clear form
        oldPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();
        
        // Show success message
        Get.snackbar(
          '✅ Berhasil',
          response.message ?? 'Kata sandi berhasil diubah!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          icon: const Icon(Icons.check_circle, color: Colors.white),
        );

        // Wait a bit then navigate back
        await Future.delayed(const Duration(milliseconds: 500));
        Get.back();
        
      } else {
        // API returned success=false
        print('⚠️ Password change failed');
        print('   Reason: ${response.message}');
        
        Get.snackbar(
          '⚠️ Gagal',
          response.message ?? 'Gagal mengubah kata sandi',
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
        );
      }
      
      print('🔐 ═══════════════════════════════════════════');
      print('');
      
    } catch (e) {
      print('');
      print('❌ ═══════════════════════════════════════════');
      print('❌ CHANGE PASSWORD ERROR');
      print('❌ ═══════════════════════════════════════════');
      print('❌ Error: $e');
      print('❌ ═══════════════════════════════════════════');
      print('');
      
      // Extract error message
      String errorMessage = 'Gagal mengubah kata sandi';
      
      if (e.toString().contains('Exception:')) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      } else if (e.toString().contains('kata sandi lama tidak sesuai')) {
        errorMessage = 'Kata sandi lama tidak sesuai';
      } else if (e.toString().contains('401') || e.toString().contains('Unauthorized')) {
        errorMessage = 'Session tidak valid. Silakan login ulang.';
      }
      
      Get.snackbar(
        '❌ Error',
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
      );
    } finally {
      isLoading.value = false;
    }
  }
}