import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/auth_service.dart';

class ForgotPasswordController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  final isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  Future<void> sendOtp() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      print('🔄 Sending OTP...');
      print('📧 Email: ${emailController.text.trim()}');
      
      final response = await _authService.sendOtp(
        email: emailController.text.trim(),
      );

      print('✅ Send OTP Success!');
      print('📨 Message: ${response.message}');

      _showSuccess('Kode OTP berhasil dikirim ke email Anda');

      await Future.delayed(const Duration(milliseconds: 500));
      Get.toNamed(
        AppRoutes.VERIFY_OTP,
        arguments: emailController.text.trim(),
      );

    } catch (e) {
      print('❌ Send OTP Error: $e');

      String errorMessage = _parseErrorMessage(e.toString());
      _showError(errorMessage);

    } finally {
      isLoading.value = false;
    }
  }

  String _parseErrorMessage(String error) {
    final errorLower = error.toLowerCase();

    if (errorLower.contains('email') && 
        (errorLower.contains('not found') || 
         errorLower.contains('tidak terdaftar') ||
         errorLower.contains('tidak ditemukan'))) {
      return 'Email tidak terdaftar. Silakan daftar terlebih dahulu.';
    }
    
    if (errorLower.contains('socketexception') || 
        errorLower.contains('internet') || 
        errorLower.contains('network')) {
      return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
    }
    
    if (errorLower.contains('timeout')) {
      return 'Koneksi timeout. Silakan coba lagi.';
    }
    
    if (errorLower.contains('server') || errorLower.contains('500')) {
      return 'Server sedang bermasalah. Silakan coba lagi nanti.';
    }
    
    // Clean up message
    String cleanError = error
        .replaceAll('Exception:', '')
        .replaceAll('Exception', '')
        .trim();
    
    if (cleanError.length > 100 || cleanError.contains('http')) {
      return 'Gagal mengirim OTP. Silakan coba lagi.';
    }
    
    return cleanError.isNotEmpty ? cleanError : 'Gagal mengirim OTP. Silakan coba lagi.';
  }

  void goToLogin() {
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  // Helper Methods
  void _showSuccess(String message) {
    Get.snackbar(
      'Berhasil',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFF10B981),
      colorText: Colors.white,
      icon: const Icon(Icons.check_circle, color: Colors.white),
      duration: const Duration(seconds: 3),
    );
  }

  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFEF4444),
      colorText: Colors.white,
      icon: const Icon(Icons.error, color: Colors.white),
      duration: const Duration(seconds: 3),
    );
  }
}