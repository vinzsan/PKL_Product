// lib/core/utils/helpers/snackbar_helper.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SnackbarHelper {
  // ═══════════════════════════════════════════
  // SUCCESS SNACKBAR
  // ═══════════════════════════════════════════
  
  static void showSuccess(String message) {
    Get.snackbar(
      'Berhasil',
      message,
      backgroundColor: const Color(0xFF16A34A),
      colorText: Colors.white,
      icon: const Icon(Icons.check_circle, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }
  
  // ═══════════════════════════════════════════
  // ERROR SNACKBAR
  // ═══════════════════════════════════════════
  
  static void showError(String message) {
    Get.snackbar(
      'Gagal',
      message,
      backgroundColor: const Color(0xFFEF4444),
      colorText: Colors.white,
      icon: const Icon(Icons.error, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }
  
  // ═══════════════════════════════════════════
  // WARNING SNACKBAR
  // ═══════════════════════════════════════════
  
  static void showWarning(String message) {
    Get.snackbar(
      'Perhatian',
      message,
      backgroundColor: const Color(0xFFFF9F43),
      colorText: Colors.white,
      icon: const Icon(Icons.warning, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }

  // ═══════════════════════════════════════════
  // INFO SNACKBAR (NEW!)
  // ═══════════════════════════════════════════
  
  static void showInfo(String message) {
    Get.snackbar(
      'Informasi',
      message,
      backgroundColor: const Color(0xFF0D5EF4),
      colorText: Colors.white,
      icon: const Icon(Icons.info, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }
}