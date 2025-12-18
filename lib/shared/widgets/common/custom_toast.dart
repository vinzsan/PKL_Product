import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Custom Toast yang PERSIS seperti desain Figma
/// - Muncul dari atas dengan slide animation
/// - Auto-hide setelah 3 detik
/// - Design: Icon (kiri) + Title + Close button (kanan)
/// 
/// Lokasi file: lib/shared/widgets/toast/custom_toast.dart
class CustomToast {
  
  /// Menampilkan toast sukses (HIJAU)
  static void showSuccess({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.rawSnackbar(
      messageText: _buildContent(title, message, true),
      backgroundColor: Colors.transparent,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 50),
      padding: EdgeInsets.zero,
      duration: duration,
      animationDuration: const Duration(milliseconds: 400),
      snackStyle: SnackStyle.FLOATING,
      barBlur: 0,
      overlayBlur: 0,
      isDismissible: true,
      dismissDirection: DismissDirection.up,
      borderRadius: 8,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  /// Menampilkan toast error (MERAH)
  static void showError({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.rawSnackbar(
      messageText: _buildContent(title, message, false),
      backgroundColor: Colors.transparent,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 50),
      padding: EdgeInsets.zero,
      duration: duration,
      animationDuration: const Duration(milliseconds: 400),
      snackStyle: SnackStyle.FLOATING,
      barBlur: 0,
      overlayBlur: 0,
      isDismissible: true,
      dismissDirection: DismissDirection.up,
      borderRadius: 8,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  /// Build content sesuai Figma: [Icon] Title [X]
  static Widget _buildContent(String title, String message, bool isSuccess) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ✅ Icon (Circle dengan check/close)
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isSuccess 
                  ? const Color(0xFF4CAF50) // Hijau
                  : const Color(0xFFE53935), // Merah
              shape: BoxShape.circle,
            ),
            child: Icon(
              isSuccess ? Icons.check_rounded : Icons.close_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          
          const SizedBox(width: 12),
          
          // ✅ Title + Message
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2C3E50),
                    height: 1.2,
                  ),
                ),
                if (message.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF666666),
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          
          const SizedBox(width: 8),
          
          // ✅ Close button
          GestureDetector(
            onTap: () => Get.closeCurrentSnackbar(),
            child: Container(
              padding: const EdgeInsets.all(4),
              child: const Icon(
                Icons.close,
                size: 18,
                color: Color(0xFF999999),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


/// Extension untuk memudahkan penggunaan
extension ToastExtension on GetInterface {
  void successToast(String title, String message) {
    CustomToast.showSuccess(title: title, message: message);
  }

  void errorToast(String title, String message) {
    CustomToast.showError(title: title, message: message);
  }
}