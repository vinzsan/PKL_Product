import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/auth_service.dart';

class VerifyOtpController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  late final String email;
  final formKey = GlobalKey<FormState>();
  final otpCode = ''.obs;
  final isLoading = false.obs;
  final countdown = 60.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();

    // Get email from arguments
    final args = Get.arguments;
    if (args is String && args.isNotEmpty) {
      email = args;
      print('📧 Email for OTP: $email');
    } else {
      email = '';
      Future.delayed(Duration.zero, () {
        _showError('Data tidak valid');
        Get.offAllNamed(AppRoutes.FORGOT_PASSWORD);
      });
    }

    _startCountdown();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void _startCountdown() {
    countdown.value = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value == 0) {
        timer.cancel();
      } else {
        countdown.value--;
      }
    });
  }

  String formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  Future<void> resendOtp() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      print('🔄 Resending OTP...');
      
      final response = await _authService.sendOtp(email: email);

      print('✅ Resend OTP Success!');

      _showSuccess('Kode OTP berhasil dikirim ulang');
      _startCountdown();

    } catch (e) {
      print('❌ Resend OTP Error: $e');
      _showError('Gagal mengirim ulang OTP. Silakan coba lagi.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp() async {
    if (otpCode.value.length < 4) {
      _showWarning('Kode OTP harus 4 digit');
      return;
    }

    isLoading.value = true;

    try {
      print('🔄 Verifying OTP...');
      print('🔢 OTP Code: ${otpCode.value}');
      
      final response = await _authService.verifyOtp(
        email: email,
        otp: otpCode.value,
      );

      print('✅ Verify OTP Success!');
      print('📨 Message: ${response.message}');

      _showSuccess('OTP valid, silakan reset password');

      await Future.delayed(const Duration(milliseconds: 500));
      Get.toNamed(
        AppRoutes.RESET_PASSWORD,
        arguments: {
          'email': email,
          'otp': otpCode.value,
        },
      );

    } catch (e) {
      print('❌ Verify OTP Error: $e');
      
      String errorMessage = _parseErrorMessage(e.toString());
      _showError(errorMessage);
      
    } finally {
      isLoading.value = false;
    }
  }

  String _parseErrorMessage(String error) {
    final errorLower = error.toLowerCase();
    
    if (errorLower.contains('expired') || 
        errorLower.contains('kadaluarsa') ||
        errorLower.contains('sudah kadaluarsa')) {
      return 'Kode OTP sudah kadaluarsa. Silakan kirim ulang.';
    }
    
    if (errorLower.contains('invalid') || 
        errorLower.contains('salah') ||
        errorLower.contains('tidak valid')) {
      return 'Kode OTP salah. Silakan periksa kembali.';
    }
    
    if (errorLower.contains('socketexception') || 
        errorLower.contains('internet') || 
        errorLower.contains('network')) {
      return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
    }
    
    // Clean up message
    String cleanError = error
        .replaceAll('Exception:', '')
        .replaceAll('Exception', '')
        .trim();
    
    if (cleanError.length > 100 || cleanError.contains('http')) {
      return 'Kode OTP salah atau sudah kadaluarsa.';
    }
    
    return cleanError.isNotEmpty ? cleanError : 'Verifikasi gagal. Silakan coba lagi.';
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

  void _showWarning(String message) {
    Get.snackbar(
      'Perhatian',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFF59E0B),
      colorText: Colors.white,
      icon: const Icon(Icons.warning, color: Colors.white),
      duration: const Duration(seconds: 3),
    );
  }
}