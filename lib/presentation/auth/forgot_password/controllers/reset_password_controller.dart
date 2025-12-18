import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/auth_service.dart';
import 'package:pkl_hummatech/shared/widgets/common/custom_toast.dart';

class ResetPasswordController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  late final String email;
  late final String otp;

  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null && args is Map<String, dynamic>) {
      email = args['email'] ?? '';
      otp = args['otp'] ?? '';

      print('📧 Email: $email');
      print('🔢 OTP: $otp');

      if (email.isEmpty || otp.isEmpty) {
        Future.delayed(Duration.zero, () {
          CustomToast.showError(
            title: 'Data Tidak Valid',
            message: 'Email atau OTP tidak ditemukan',
          );
          Get.offAllNamed(AppRoutes.FORGOT_PASSWORD);
        });
      }
    } else {
      email = '';
      otp = '';

      Future.delayed(Duration.zero, () {
        CustomToast.showError(
          title: 'Data Tidak Valid',
          message: 'Email atau OTP tidak ditemukan',
        );
        Get.offAllNamed(AppRoutes.FORGOT_PASSWORD);
      });
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Wajib konfirmasi kata sandi';
    }
    if (value != passwordController.text) {
      return 'Konfirmasi tidak cocok';
    }
    return null;
  }

  // ═══════════════════════════════════════════════════════
  // 🔧 FIXED: USE CORRECT API ENDPOINT /api/new-password
  // ═══════════════════════════════════════════════════════
  Future<void> resetPassword() async {
    if (!formKey.currentState!.validate()) {
      CustomToast.showError(
        title: 'Form Tidak Valid',
        message: 'Harap lengkapi semua field dengan benar',
      );
      return;
    }

    if (email.isEmpty || otp.isEmpty) {
      CustomToast.showError(
        title: 'Data Tidak Valid',
        message: 'Email atau OTP tidak ditemukan',
      );
      return;
    }

    isLoading.value = true;

    try {
      print('');
      print('🔄 ═══════════════════════════════════════════════════════');
      print('🔄 RESET PASSWORD - START');
      print('🔄 ═══════════════════════════════════════════════════════');
      print('📧 Email: $email');
      print('🔢 OTP: $otp');
      print('🔒 New Password Length: ${passwordController.text.length}');
      print('');
      
      // ✅ CORRECT API CALL BASED ON POSTMAN
      // Endpoint: POST /api/new-password
      // Body: {
      //   "email": "...",
      //   "otp": "...",
      //   "new_password": "...",
      //   "new_password_confirmation": "..."
      // }
      
      final response = await _authService.resetPassword(
        email: email,
        otp: otp,
        newPassword: passwordController.text,
        newPasswordConfirmation: confirmPasswordController.text,
      );

      print('✅ Reset Password Success!');
      print('📨 Message: ${response.message}');
      print('🔄 ═══════════════════════════════════════════════════════');
      print('');

      CustomToast.showSuccess(
        title: 'Berhasil!',
        message: 'Password berhasil direset',
      );

      await Future.delayed(const Duration(milliseconds: 1500));
      Get.offAllNamed(AppRoutes.LOGIN);

    } catch (e) {
      print('');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ RESET PASSWORD ERROR');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ Error: $e');
      print('❌ ═══════════════════════════════════════════════════════');
      print('');
      
      final errorData = _parseError(e.toString());
      
      CustomToast.showError(
        title: errorData['title']!,
        message: errorData['message']!,
        duration: const Duration(seconds: 5),
      );
      
    } finally {
      isLoading.value = false;
    }
  }

  // ═══════════════════════════════════════════════════════
  // ERROR PARSER
  // ═══════════════════════════════════════════════════════
  Map<String, String> _parseError(String error) {
    final errorLower = error.toLowerCase();
    
    // OTP expired/invalid
    if (errorLower.contains('expired') || 
        errorLower.contains('invalid') ||
        errorLower.contains('kadaluarsa') ||
        errorLower.contains('salah')) {
      return {
        'title': 'OTP Tidak Valid',
        'message': 'Kode OTP tidak valid atau sudah kadaluarsa.\n\nSilakan ulangi proses forgot password.',
      };
    }
    
    // Password validation errors
    if (errorLower.contains('password')) {
      if (errorLower.contains('short') || 
          errorLower.contains('weak') ||
          errorLower.contains('minimal') ||
          errorLower.contains('min')) {
        return {
          'title': 'Password Terlalu Pendek',
          'message': 'Password minimal 8 karakter',
        };
      }
      
      if (errorLower.contains('confirmation') || 
          errorLower.contains('tidak sama') ||
          errorLower.contains('match')) {
        return {
          'title': 'Password Tidak Cocok',
          'message': 'Password dan konfirmasi password tidak sama',
        };
      }
    }
    
    // Validation errors (422)
    if (errorLower.contains('validation') || errorLower.contains('422')) {
      return {
        'title': 'Data Tidak Valid',
        'message': 'Periksa kembali form Anda',
      };
    }
    
    // Connection errors
    if (errorLower.contains('socketexception') || 
        errorLower.contains('internet') || 
        errorLower.contains('network') ||
        errorLower.contains('connection')) {
      return {
        'title': 'Koneksi Gagal',
        'message': 'Tidak dapat terhubung ke server.\nPeriksa koneksi internet Anda.',
      };
    }
    
    // Timeout
    if (errorLower.contains('timeout')) {
      return {
        'title': 'Koneksi Timeout',
        'message': 'Koneksi timeout.\nSilakan coba lagi.',
      };
    }
    
    // Server errors
    if (errorLower.contains('server') || errorLower.contains('500')) {
      return {
        'title': 'Server Bermasalah',
        'message': 'Server sedang bermasalah.\nSilakan coba lagi nanti.',
      };
    }
    
    // Clean up message
    String cleanError = error
        .replaceAll('Exception:', '')
        .replaceAll('Exception', '')
        .replaceAll('Error:', '')
        .trim();
    
    if (cleanError.length > 100 || 
        cleanError.contains('http') ||
        cleanError.contains('stack') ||
        cleanError.contains('dart:')) {
      cleanError = 'Gagal reset password.\nSilakan coba lagi.';
    }
    
    return {
      'title': 'Reset Password Gagal',
      'message': cleanError.isNotEmpty ? cleanError : 'Gagal reset password. Silakan coba lagi.',
    };
  }
}