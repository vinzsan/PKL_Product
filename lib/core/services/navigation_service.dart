import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';

/// Navigation Service untuk handle routing berdasarkan user status
class NavigationService {
  final StorageService _storageService = Get.find<StorageService>();

  /// Check apakah user sudah login
  Future<bool> isLoggedIn() async {
    final token = await _storageService.getString('token');
    return token != null && token.isNotEmpty;
  }

  /// Check apakah user sudah approved
  Future<bool> isUserApproved() async {
    final isApproved = await _storageService.getBool('is_approved');
    return isApproved ?? false;
  }

  /// Navigate to initial route berdasarkan user status
  Future<void> navigateToInitialRoute() async {
    final loggedIn = await isLoggedIn();
    
    if (!loggedIn) {
      // Belum login → ke Onboarding/Login
      Get.offAllNamed(AppRoutes.ONBOARDING2);
      return;
    }

    // Sudah login, check approval status
    final approved = await isUserApproved();
    
    if (approved) {
      // User sudah approved → Dashboard (Project, Absensi, Home, Piket, Profile)
      Get.offAllNamed(AppRoutes.MAIN_APPROVED);
    } else {
      // User belum approved → Home Lowongan (Home, Apply, Lowongan, Profile)
      Get.offAllNamed(AppRoutes.MAIN_UNAPPROVED);
    }
  }

  /// Navigate setelah login success
  Future<void> afterLogin({required bool isApproved}) async {
    // Save approval status
    await _storageService.saveBool('is_approved', isApproved);
    
    if (isApproved) {
      // Approved → Dashboard
      Get.offAllNamed(AppRoutes.MAIN_APPROVED);
    } else {
      // Belum approved → Home Lowongan
      Get.offAllNamed(AppRoutes.MAIN_UNAPPROVED);
    }
  }

  /// Navigate setelah register success
  void afterRegister() {
    // Register → Data Diri
    Get.toNamed(AppRoutes.DATA_DIRI);
  }

  /// Navigate setelah data diri success
  void afterDataDiri() {
    // Data Diri → Login
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  /// Navigate setelah forgot password flow
  void afterResetPassword() {
    // Reset Password → Login
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  /// Logout dan clear data
  Future<void> logout() async {
    await _storageService.remove('token');
    await _storageService.remove('is_approved');
    await _storageService.remove('user_data');
    
    // Logout → Onboarding
    Get.offAllNamed(AppRoutes.ONBOARDING1);
  }

  /// Navigate to profile detail
  void toProfile() {
    Get.toNamed(AppRoutes.PROFILE);
  }

  /// Navigate to notification
  void toNotification() {
    Get.toNamed(AppRoutes.NOTIFICATION);
  }

  /// Navigate to detail lowongan
  void toDetailLowongan({String? lowonganId}) {
    Get.toNamed(
      AppRoutes.LOWONGAN,
      arguments: {'lowongan_id': lowonganId},
    );
  }

  /// Navigate to apply job
  void toApplyJob({String? lowonganId}) {
    Get.toNamed(
      AppRoutes.APPLY_JOB,
      arguments: {'lowongan_id': lowonganId},
    );
  }

  /// Navigate to search
  void toSearch() {
    Get.toNamed(AppRoutes.SEARCH);
  }

  /// Navigate to filter
  void toFilter() {
    Get.toNamed(AppRoutes.FILTER);
  }

  /// Navigate to applied jobs (riwayat lamaran)
  void toAppliedJobs() {
    Get.toNamed(AppRoutes.APPLIED_JOBS);
  }

  /// Navigate to detail project
  void toDetailProject({String? projectId}) {
    Get.toNamed(
      AppRoutes.DETAIL_PROJECT,
      arguments: {'project_id': projectId},
    );
  }

  /// Navigate to route project
  void toRouteProject() {
    Get.toNamed(AppRoutes.ROUTE_PROJECT);
  }

  /// Navigate to revisi
  void toRevisi({String? projectId}) {
    Get.toNamed(
      AppRoutes.REVISI,
      arguments: {'project_id': projectId},
    );
  }

  /// Navigate to riwayat presentasi
  void toRiwayatPresentasi() {
    Get.toNamed(AppRoutes.RIWAYAT_PRESENTASI);
  }

  /// Navigate to tambah jurnal
  void toTambahJurnal() {
    Get.toNamed(AppRoutes.TAMBAH_JURNAL);
  }

  /// Navigate to upload izin absen
  void toUploadIzinAbsen() {
    Get.toNamed(AppRoutes.UPLOAD_IZIN_ABSEN);
  }

  /// Navigate to detail pribadi
  void toDetailPribadi() {
    Get.toNamed(AppRoutes.DETAIL_PRIBADI);
  }

  /// Navigate to data pribadi (CV)
  void toDataPribadi() {
    Get.toNamed(AppRoutes.DATA_PRIBADI);
  }

  /// Navigate to notification settings
  void toNotificationSettings() {
    Get.toNamed(AppRoutes.NOTIFICATION_SETTINGS);
  }

  /// Navigate to change password
  void toChangePassword() {
    Get.toNamed(AppRoutes.CHANGE_PASSWORD);
  }
}