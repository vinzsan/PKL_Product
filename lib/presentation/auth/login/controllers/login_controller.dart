import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/auth_service.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/shared/widgets/common/custom_toast.dart';

class LoginController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final StorageService _storageService = Get.find<StorageService>();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final rememberMe = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedEmail();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // ═══════════════════════════════════════════
  // LOAD SAVED EMAIL
  // ═══════════════════════════════════════════
  
  void _loadSavedEmail() {
    final savedEmail = _storageService.getString('saved_email');
    if (savedEmail != null && savedEmail.isNotEmpty) {
      emailController.text = savedEmail;
      rememberMe.value = true;
    }
  }

  // ═══════════════════════════════════════════
  // TOGGLES
  // ═══════════════════════════════════════════
  
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  // ═══════════════════════════════════════════
  // VALIDATION
  // ═══════════════════════════════════════════
  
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
    return null;
  }

  // ═══════════════════════════════════════════
  // LOGIN
  // ═══════════════════════════════════════════
  
  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      CustomToast.showError(
        title: 'Data Tidak Valid',
        message: 'Harap lengkapi email dan password',
      );
      return;
    }

    isLoading.value = true;

    try {
      print('🚀 LOGIN START');
      final email = emailController.text.trim();
      final password = passwordController.text;
      
      print('📧 Email: $email');
      
      final response = await _authService.login(
        email: email,
        password: password,
      );

      print('✅ Login Success!');
      print('📧 User Email: ${response.user?.email}');
      print('🆔 User ID: ${response.user?.id}');
      print('👤 User Role: ${response.user?.role}');
      print('🔑 Has Token: ${response.hasValidToken}');
      
      // ✅ Save email if remember me
      if (rememberMe.value) {
        await _storageService.saveString('saved_email', email);
      } else {
        await _storageService.remove('saved_email');
      }

      // ✅ TOAST SUCCESS
      CustomToast.showSuccess(
        title: 'Login Berhasil!',
        message: 'Selamat datang, ${response.user?.name ?? email}',
      );

      await Future.delayed(const Duration(milliseconds: 1500));

      // ✅ Navigate based on role
      final role = response.user?.role?.toLowerCase() ?? 'pending';

      if (role == 'pending') {
        Get.offAllNamed(AppRoutes.DATA_DIRI);
      } else if (role == 'approved' || role == 'siswa') {
        // ✅ Arahkan ke MAIN_APPROVED (MainWrapperApproved dengan binding)
        Get.offAllNamed(AppRoutes.MAIN_APPROVED);
      } else {
        // ✅ Untuk role lain (admin, mentor, dll) juga ke MAIN_APPROVED
        Get.offAllNamed(AppRoutes.MAIN_APPROVED);
      }

    } catch (e) {
      print('❌ Login Error: $e');
      
      final errorData = _parseError(e.toString());
      
      // ✅ TOAST ERROR
      CustomToast.showError(
        title: errorData['title']!,
        message: errorData['message']!,
        duration: const Duration(seconds: 5),
      );

    } finally {
      isLoading.value = false;
    }
  }

  // ═══════════════════════════════════════════
  // ERROR PARSER
  // ═══════════════════════════════════════════
  
  Map<String, String> _parseError(String error) {
    final errorLower = error.toLowerCase();
    
    // Wrong credentials
    if (errorLower.contains('email atau password salah') ||
        errorLower.contains('wrong') ||
        errorLower.contains('incorrect') ||
        errorLower.contains('invalid credentials') ||
        errorLower.contains('unauthorized') ||
        errorLower.contains('401')) {
      return {
        'title': 'Login Gagal',
        'message': 'Email atau password yang Anda masukkan salah.\n\nSilakan coba lagi.',
      };
    }
    
    // Email not found
    if (errorLower.contains('email') && 
        (errorLower.contains('tidak ditemukan') ||
         errorLower.contains('not found') ||
         errorLower.contains('does not exist'))) {
      return {
        'title': 'Email Tidak Terdaftar',
        'message': 'Email "${emailController.text.trim()}" tidak terdaftar.\n\nDaftar terlebih dahulu.',
      };
    }
    
    // Validation errors
    if (errorLower.contains('validation') || 
        errorLower.contains('422')) {
      return {
        'title': 'Data Tidak Valid',
        'message': 'Periksa kembali email dan password Anda.',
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
    if (errorLower.contains('server') || 
        errorLower.contains('500')) {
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
      'title': 'Login Gagal',
      'message': cleanError.isNotEmpty ? cleanError : 'Silakan coba lagi.',
    };
  }

  // ═══════════════════════════════════════════
  // NAVIGATION
  // ═══════════════════════════════════════════
  
  void goToRegister() {
    Get.toNamed(AppRoutes.REGISTER);
  }

  void goToForgotPassword() {
    Get.toNamed(AppRoutes.FORGOT_PASSWORD);
  }
}