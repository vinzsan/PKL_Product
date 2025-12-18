import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pkl_hummatech/core/services/api_service.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/core/constant/api_constants.dart';
import 'package:pkl_hummatech/data/models/auth/user_model.dart';

class DetailPribadiController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final StorageService _storage = Get.find<StorageService>();
  final ImagePicker _picker = ImagePicker();

  // Observable data
  final profileImage = Rx<File?>(null);
  final profileImageUrl = RxnString();
  final name = 'Loading...'.obs;
  final school = 'Loading...'.obs;
  final major = 'Loading...'.obs;
  final nisn = ''.obs;
  final address = ''.obs;
  final phone = ''.obs;
  final birthPlace = ''.obs;
  final birthDate = ''.obs;
  final role = 'UI/UX Design'.obs;
  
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
      print('👤 LOADING DETAIL PRIBADI');
      print('👤 ═══════════════════════════════════════════');
      
      final response = await _api.get(ApiConstants.profileDetail);
      
      if (response['data'] != null) {
        user.value = UserModel.fromJson(response['data']);
        
        // Update all fields
        name.value = user.value?.name ?? 'Nama Peserta';
        school.value = user.value?.sekolah ?? '-';
        major.value = user.value?.jurusan ?? '-';
        nisn.value = user.value?.nomorIdentitas ?? '-';
        address.value = user.value?.alamat ?? '-';
        phone.value = user.value?.telepon ?? '-';
        birthPlace.value = user.value?.tempatLahir ?? '-';
        birthDate.value = _formatDate(user.value?.tanggalLahir) ?? '-';
        role.value = user.value?.role ?? 'Peserta';
        
        // Set profile photo URL
        if (user.value?.profilePhoto != null && user.value!.profilePhoto!.isNotEmpty) {
          profileImageUrl.value = user.value!.getProfilePhotoUrl(
            ApiConstants.baseUrl.replaceAll('/api', '')
          );
        }
        
        print('✅ Profile loaded');
        print('   Name: ${name.value}');
        print('   School: ${school.value}');
        print('   Photo URL: ${profileImageUrl.value}');
      }
      
      print('👤 ═══════════════════════════════════════════');
      print('');
      
    } catch (e) {
      print('');
      print('❌ LOAD DETAIL PRIBADI ERROR: $e');
      print('');
      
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

  /// ✅ FORMAT DATE
  String? _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;
    
    try {
      final date = DateTime.parse(dateStr);
      final months = [
        '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
        'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
      ];
      return '${date.day} ${months[date.month]} ${date.year}';
    } catch (e) {
      return dateStr;
    }
  }

  /// ✅ PICK IMAGE FROM CAMERA
  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1000,
        maxHeight: 1000,
        imageQuality: 80,
      );

      if (image != null) {
        profileImage.value = File(image.path);
        
        // Upload to server
        await uploadProfilePhoto(File(image.path));
      }
    } catch (e) {
      print('❌ Camera error: $e');
      Get.snackbar(
        '❌ Error',
        'Gagal mengambil foto: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
      );
    }
  }

  /// ✅ PICK IMAGE FROM GALLERY
  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1000,
        maxHeight: 1000,
        imageQuality: 80,
      );

      if (image != null) {
        profileImage.value = File(image.path);
        
        // Upload to server
        await uploadProfilePhoto(File(image.path));
      }
    } catch (e) {
      print('❌ Gallery error: $e');
      Get.snackbar(
        '❌ Error',
        'Gagal mengambil foto: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
      );
    }
  }

  /// ✅ UPLOAD PROFILE PHOTO
  Future<void> uploadProfilePhoto(File imageFile) async {
    try {
      isUploadingPhoto.value = true;
      
      print('');
      print('📸 UPLOADING PROFILE PHOTO...');
      
      final userId = user.value?.id ?? _storage.getString('user_id');
      
      if (userId == null || userId.isEmpty) {
        throw Exception('User ID tidak ditemukan');
      }
      
      final response = await _api.putMultipart(
        ApiConstants.uploadProfilePhoto(userId),
        files: {
          'profile': imageFile,
        },
        fields: {
          '_method': 'PUT',
        },
      );
      
      if (response['data'] != null) {
        user.value = UserModel.fromJson(response['data']);
        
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
      
    } catch (e) {
      print('❌ UPLOAD ERROR: $e');
      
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

  /// ✅ SHOW IMAGE SOURCE DIALOG
  void showImageSourceDialog() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Pilih Sumber Gambar',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Color(0xFF0066FF)),
              title: const Text('Kamera'),
              onTap: () {
                Get.back();
                pickImageFromCamera();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Color(0xFF0066FF)),
              title: const Text('Galeri'),
              onTap: () {
                Get.back();
                pickImageFromGallery();
              },
            ),
          ],
        ),
      ),
    );
  }

  void navigateToEditInfo() {
    Get.snackbar(
      'Info',
      'Fitur edit informasi segera hadir!',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }
}