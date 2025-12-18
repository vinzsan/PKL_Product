import 'package:get/get.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/core/constant/storage_constants.dart';

class MainWrapperController extends GetxController {
  final _storageService = Get.find<StorageService>();
  
  // Observable untuk current tab index
  final currentIndex = 0.obs;
  
  // Check apakah user sudah approved
  bool get isApproved {
    final userRole = _storageService.getString(StorageConstants.userRole) ?? 'pending';
    return userRole.toLowerCase() == 'approved';
  }
  
  @override
  void onInit() {
    super.onInit();
    // ✅ PERBAIKAN: Set default index berdasarkan user status
    if (isApproved) {
      currentIndex.value = 2; // Default ke Dashboard (Home) - index 2
    } else {
      currentIndex.value = 0; // Default ke Home Lowongan
    }
  }
  
  /// Change tab dengan index baru
  void changeTab(int index) {
    currentIndex.value = index;
  }
  
  /// Get current tab index
  int get getCurrentIndex => currentIndex.value;
  
  /// Get total tabs berdasarkan status
  int get totalTabs => isApproved ? 5 : 4;
  
  /// ✅ PERBAIKAN: Reset ke home tab (Dashboard untuk approved user)
  void resetToHome() {
    if (isApproved) {
      currentIndex.value = 2; // Dashboard di index 2
    } else {
      currentIndex.value = 0; // Home Lowongan pertama
    }
  }
  
  /// ✅ NEW: Method untuk navigate ke Dashboard dari luar
  void navigateToDashboard() {
    if (isApproved) {
      currentIndex.value = 2; // Navigate ke Dashboard
    }
  }
}