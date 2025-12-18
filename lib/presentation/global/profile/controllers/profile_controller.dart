import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/api_service.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/core/constant/api_constants.dart';
import 'package:pkl_hummatech/data/models/auth/user_model.dart';
import '../widgets/logout_dialog_widget.dart';

class ProfileController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final StorageService _storage = Get.find<StorageService>();
  
  // Observable data
  final profileImage = Rx<File?>(null);
  final profileImageUrl = RxnString(); // ✅ NEW: URL dari server
  final name = 'Loading...'.obs;
  final school = 'Loading...'.obs;
  final major = 'Loading...'.obs;
  final role = 'Peserta'.obs;
  
  // Loading states
  final isLoading = false.obs;
  final isUploadingPhoto = false.obs;
  
  // User Model
  final Rx<UserModel?> user = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    loadProfileData();
  }

  /// ✅ LOAD PROFILE DATA FROM API
  Future<void> loadProfileData() async {
    try {
      isLoading.value = true;
      
      print('');
      print('👤 ═══════════════════════════════════════════');
      print('👤 LOADING PROFILE DATA');
      print('👤 ═══════════════════════════════════════════');
      
      // ✅ CALL API
      final response = await _api.get(ApiConstants.profileDetail);
      
      print('📥 Profile data received');
      
      // ✅ PARSE USER DATA
      if (response['data'] != null) {
        user.value = UserModel.fromJson(response['data']);
        
        // Update observable fields
        name.value = user.value?.name ?? 'Nama Peserta';
        school.value = user.value?.sekolah ?? 'Sekolah';
        major.value = user.value?.jurusan ?? 'Jurusan';
        role.value = _getRoleDisplay(user.value?.role);
        
        // ✅ Set profile photo URL
        if (user.value?.profilePhoto != null && user.value!.profilePhoto!.isNotEmpty) {
          profileImageUrl.value = user.value!.getProfilePhotoUrl(
            ApiConstants.baseUrl.replaceAll('/api', '')
          );
        }
        
        print('✅ Profile loaded successfully');
        print('   Name: ${name.value}');
        print('   School: ${school.value}');
        print('   Major: ${major.value}');
        print('   Role: ${role.value}');
        print('   Photo URL: ${profileImageUrl.value}');
      } else {
        print('⚠️ No data in response');
        _setDefaultValues();
      }
      
      print('👤 ═══════════════════════════════════════════');
      print('');
      
    } catch (e) {
      print('');
      print('❌ ═══════════════════════════════════════════');
      print('❌ LOAD PROFILE ERROR');
      print('❌ ═══════════════════════════════════════════');
      print('❌ Error: $e');
      print('❌ ═══════════════════════════════════════════');
      print('');
      
      _setDefaultValues();
      
      Get.snackbar(
        '⚠️ Peringatan',
        'Gagal memuat data profil',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ✅ SET DEFAULT VALUES
  void _setDefaultValues() {
    name.value = 'Ahmad Fauzi';
    school.value = 'SMK Negeri 1 Malang';
    major.value = 'Rekayasa Perangkat Lunak';
    role.value = 'UI/UX Design';
  }

  /// ✅ GET ROLE DISPLAY NAME
  String _getRoleDisplay(String? role) {
    if (role == null || role.isEmpty) return 'Peserta';
    
    switch (role.toLowerCase()) {
      case 'peserta':
      case 'siswa':
        return 'Peserta';
      case 'mentor':
        return 'Mentor';
      case 'admin':
        return 'Admin';
      case 'cabang':
        return 'Cabang';
      default:
        return role;
    }
  }

  /// ✅ UPDATE PROFILE IMAGE (Local)
  void updateProfileImage(File image) {
    profileImage.value = image;
    update();
  }

  /// ✅ UPLOAD PROFILE PHOTO TO SERVER
  Future<void> uploadProfilePhoto(File imageFile) async {
    try {
      isUploadingPhoto.value = true;
      
      print('');
      print('📸 ═══════════════════════════════════════════');
      print('📸 UPLOADING PROFILE PHOTO');
      print('📸 ═══════════════════════════════════════════');
      
      final userId = user.value?.id ?? _storage.getString('user_id');
      
      if (userId == null || userId.isEmpty) {
        throw Exception('User ID tidak ditemukan');
      }
      
      print('👤 User ID: $userId');
      print('📁 File: ${imageFile.path}');
      
      // ✅ UPLOAD VIA API
      final response = await _api.putMultipart(
        ApiConstants.uploadProfilePhoto(userId),
        files: {
          'profile': imageFile,
        },
        fields: {
          '_method': 'PUT',
        },
      );
      
      print('📥 Upload response received');
      
      // ✅ UPDATE LOCAL DATA
      if (response['data'] != null) {
        user.value = UserModel.fromJson(response['data']);
        
        // Update profile image URL
        if (user.value?.profilePhoto != null) {
          profileImageUrl.value = user.value!.getProfilePhotoUrl(
            ApiConstants.baseUrl.replaceAll('/api', '')
          );
        }
        
        print('✅ Photo uploaded successfully');
        
        Get.snackbar(
          '✅ Berhasil',
          'Foto profil berhasil diperbarui!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          icon: const Icon(Icons.check_circle, color: Colors.white),
        );
      }
      
      print('📸 ═══════════════════════════════════════════');
      print('');
      
    } catch (e) {
      print('');
      print('❌ ═══════════════════════════════════════════');
      print('❌ UPLOAD PHOTO ERROR');
      print('❌ ═══════════════════════════════════════════');
      print('❌ Error: $e');
      print('❌ ═══════════════════════════════════════════');
      print('');
      
      Get.snackbar(
        '❌ Error',
        'Gagal mengupload foto profil',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
      );
    } finally {
      isUploadingPhoto.value = false;
    }
  }

  /// ✅ REFRESH PROFILE
  Future<void> refreshProfile() async {
    await loadProfileData();
  }

  // ═══════════════════════════════════════════
  // NAVIGATION METHODS
  // ═══════════════════════════════════════════
  
  void navigateToDetailPribadi() {
    Get.toNamed(AppRoutes.DETAIL_PRIBADI);
  }

  void navigateToDataPribadi() {
    Get.toNamed(AppRoutes.DATA_PRIBADI);
  }

  void navigateToNotificationSettings() {
    Get.toNamed(AppRoutes.NOTIFICATION_SETTINGS);
  }

  void navigateToChangePassword() {
    Get.toNamed(AppRoutes.CHANGE_PASSWORD);
  }

  void showLogoutDialog() {
    LogoutDialogWidget.show();
  }
}