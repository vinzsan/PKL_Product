import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/auth_service.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/shared/widgets/common/custom_toast.dart';

class RegisterController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final StorageService _storageService = Get.find<StorageService>();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final acceptTerms = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // ═══════════════════════════════════════════════════════
  // TOGGLES
  // ═══════════════════════════════════════════════════════
  
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void toggleAcceptTerms(bool? value) {
    acceptTerms.value = value ?? false;
  }

  // ═══════════════════════════════════════════════════════
  // VALIDATION
  // ═══════════════════════════════════════════════════════
  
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
      return 'Silakan konfirmasi kata sandi';
    }
    if (value != passwordController.text) {
      return 'Kata sandi tidak sama';
    }
    return null;
  }

  // ═══════════════════════════════════════════════════════
  // REGISTER - TWO-STEP FLOW (Register → Assign Role)
  // ═══════════════════════════════════════════════════════
  
  Future<void> register() async {
    // ✅ Validasi form
    if (!formKey.currentState!.validate()) {
      CustomToast.showError(
        title: 'Data Tidak Valid',
        message: 'Harap lengkapi semua field dengan benar',
      );
      return;
    }

    // ✅ Validasi terms
    if (!acceptTerms.value) {
      CustomToast.showError(
        title: 'Syarat & Ketentuan',
        message: 'Anda harus menyetujui syarat dan ketentuan',
      );
      return;
    }

    isLoading.value = true;

    try {
      print('');
      print('🚀 ═══════════════════════════════════════════════════════');
      print('🚀 REGISTER FLOW - TWO-STEP (FIXED)');
      print('🚀 ═══════════════════════════════════════════════════════');
      
      final email = emailController.text.trim();
      final password = passwordController.text;
      
      print('📧 Email: $email');
      print('🔒 Password length: ${password.length}');
      print('');
      
      // ═══════════════════════════════════════════════════════
      // STEP 1: REGISTER (NO TOKEN EXPECTED)
      // ═══════════════════════════════════════════════════════
      print('📝 STEP 1: Calling /api/register...');
      
      final registerResponse = await _authService.register(
        email: email,
        password: password,
        passwordConfirmation: confirmPasswordController.text,
      );

      print('📦 Register Response:');
      print('   Success: ${registerResponse.success}');
      print('   Message: ${registerResponse.message}');
      print('   Has Token: ${registerResponse.hasValidToken}');
      print('   Has User: ${registerResponse.hasValidUser}');
      
      if (registerResponse.user?.id == null) {
        throw Exception('User ID tidak ditemukan dalam response!');
      }
      
      final userId = registerResponse.user!.id!;
      print('   User ID: $userId');
      print('');

      // ═══════════════════════════════════════════════════════
      // STEP 2: ASSIGN ROLE PESERTA (GETS TOKEN)
      // ═══════════════════════════════════════════════════════
      print('👤 STEP 2: Assigning role "peserta"...');
      
      final assignResponse = await _authService.assignRole(
        userId: userId,
        role: 'peserta',
      );

      print('📦 Assign Role Response:');
      print('   Success: ${assignResponse.success}');
      print('   Message: ${assignResponse.message}');
      print('   Has Token: ${assignResponse.hasValidToken}');
      
      if (!assignResponse.hasValidToken || assignResponse.token == null) {
        throw Exception(
          'CRITICAL: Assign role berhasil tapi tidak dapat token!\n'
          'Response: ${assignResponse.message}'
        );
      }

      // ═══════════════════════════════════════════════════════
      // SAVE TOKEN & DATA
      // ═══════════════════════════════════════════════════════
      print('');
      print('💾 ═══════════════════════════════════════════════════════');
      print('💾 SAVING TOKEN FROM ASSIGN ROLE RESPONSE');
      print('💾 ═══════════════════════════════════════════════════════');
      
      await _storageService.saveToken(assignResponse.token!);
      
      print('✅ Token saved: ${assignResponse.token!.substring(0, 20)}...');
      print('✅ Length: ${assignResponse.token!.length} characters');
      
      // ✅ VERIFY TOKEN WAS SAVED
      final savedToken = _storageService.getToken();
      if (savedToken == null || savedToken.isEmpty) {
        throw Exception('CRITICAL: Token failed to save to storage!');
      }
      
      print('✅ Token verified in storage: ${savedToken.substring(0, 20)}...');
      print('');
      
      // ✅ SAVE TEMPORARY DATA
      print('💾 Saving temporary registration data...');
      await _storageService.saveString('temp_register_email', email);
      await _storageService.saveString('temp_register_password', password);
      await _storageService.saveString('temp_user_id', userId);
      
      print('✅ Temp credentials saved');
      print('💾 ═══════════════════════════════════════════════════════');
      print('');

      // ═══════════════════════════════════════════════════════
      // FINAL VERIFICATION
      // ═══════════════════════════════════════════════════════
      print('🔍 ═══════════════════════════════════════════════════════');
      print('🔍 FINAL VERIFICATION');
      print('🔍 ═══════════════════════════════════════════════════════');
      
      final finalToken = _storageService.getToken();
      final finalEmail = _storageService.getString('temp_register_email');
      final finalUserId = _storageService.getString('temp_user_id');
      
      print('🔑 Token in storage: ${finalToken != null ? '${finalToken.substring(0, 20)}...' : 'NONE'}');
      print('📧 Email in storage: ${finalEmail ?? 'NONE'}');
      print('👤 User ID in storage: ${finalUserId ?? 'NONE'}');
      
      if (finalToken == null || finalToken.isEmpty) {
        throw Exception('CRITICAL: No token in storage after assign role!');
      }
      
      print('');
      print('✅ All data successfully saved!');
      print('✅ Ready for Data Diri submission!');
      print('🔍 ═══════════════════════════════════════════════════════');
      print('');

      // ✅ TOAST SUCCESS
      CustomToast.showSuccess(
        title: 'Registrasi Berhasil!',
        message: 'Silakan lengkapi data diri Anda',
      );

      await Future.delayed(const Duration(milliseconds: 1500));
      
      print('🚀 Navigating to Data Diri...');
      Get.offAllNamed(AppRoutes.DATA_DIRI);
      
      print('✅ Register flow completed!');
      print('🚀 ═══════════════════════════════════════════════════════');
      print('');

    } catch (e, stackTrace) {
      print('');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ REGISTER ERROR');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ Error: $e');
      print('❌ Stack trace:');
      print(stackTrace);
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
    
    // Email already registered
    if (errorLower.contains('email') && 
        (errorLower.contains('already') || 
         errorLower.contains('sudah') || 
         errorLower.contains('terdaftar') ||
         errorLower.contains('exists') ||
         errorLower.contains('taken') ||
         errorLower.contains('digunakan'))) {
      return {
        'title': 'Email Sudah Terdaftar',
        'message': 'Email "${emailController.text.trim()}" sudah digunakan.\n\nGunakan email lain atau login.',
      };
    }
    
    // Validation errors
    if (errorLower.contains('validation') || errorLower.contains('422')) {
      if (errorLower.contains('email')) {
        return {
          'title': 'Email Tidak Valid',
          'message': 'Format email salah.\nGunakan format: nama@domain.com',
        };
      }
      
      if (errorLower.contains('password')) {
        if (errorLower.contains('min') || errorLower.contains('short')) {
          return {
            'title': 'Password Terlalu Pendek',
            'message': 'Password minimal 8 karakter',
          };
        }
        if (errorLower.contains('confirmation') || errorLower.contains('match')) {
          return {
            'title': 'Password Tidak Cocok',
            'message': 'Password dan Konfirmasi harus sama',
          };
        }
      }
      
      return {
        'title': 'Data Tidak Valid',
        'message': 'Periksa kembali form Anda.',
      };
    }
    
    // Connection errors
    if (errorLower.contains('socketexception') ||
        errorLower.contains('failed to fetch') ||
        errorLower.contains('network') ||
        errorLower.contains('connection') ||
        errorLower.contains('timeout')) {
      return {
        'title': 'Koneksi Gagal',
        'message': 'Tidak dapat terhubung ke server.\nPeriksa koneksi internet Anda.',
      };
    }
    
    // Server errors
    if (errorLower.contains('server') || errorLower.contains('500')) {
      return {
        'title': 'Server Bermasalah',
        'message': 'Server sedang bermasalah.\nSilakan coba lagi nanti.',
      };
    }
    
    // Clean error
    String cleanError = error
        .replaceAll('Exception:', '')
        .replaceAll('Exception', '')
        .replaceAll('Error:', '')
        .trim();
    
    if (cleanError.length > 100 || 
        cleanError.contains('http') ||
        cleanError.contains('stack') ||
        cleanError.contains('dart:')) {
      cleanError = 'Terjadi kesalahan.\nSilakan coba lagi.';
    }
    
    return {
      'title': 'Registrasi Gagal',
      'message': cleanError.isNotEmpty ? cleanError : 'Silakan coba lagi.',
    };
  }

  // ═══════════════════════════════════════════════════════
  // NAVIGATION
  // ═══════════════════════════════════════════════════════
  
  void goToLogin() {
    Get.offAllNamed(AppRoutes.LOGIN);
  }
}