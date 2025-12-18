import 'package:get_storage/get_storage.dart';
import 'package:pkl_hummatech/core/constant/storage_constants.dart';

class StorageService {
  final GetStorage _storage = GetStorage();
  
  // ═══════════════════════════════════════════
  // WRITE METHODS
  // ═══════════════════════════════════════════
  
  Future<void> setString(String key, String value) async {
    await _storage.write(key, value);
  }
  
  Future<void> setBool(String key, bool value) async {
    await _storage.write(key, value);
  }

  Future<void> saveString(String key, String value) async {
    await setString(key, value);
  }

  Future<void> saveBool(String key, bool value) async {
    await setBool(key, value);
  }
  
  // ═══════════════════════════════════════════
  // READ METHODS
  // ═══════════════════════════════════════════
  
  String? getString(String key) => _storage.read<String>(key);
  bool? getBool(String key) => _storage.read<bool>(key);
  
  // ═══════════════════════════════════════════
  // DELETE METHODS
  // ═══════════════════════════════════════════
  
  Future<void> remove(String key) async {
    await _storage.remove(key);
  }
  
  Future<void> clearAll() async {
    await _storage.erase();
  }
  
  // ═══════════════════════════════════════════
  // AUTH HELPERS
  // ═══════════════════════════════════════════
  
  Future<void> saveToken(String token) async {
    await setString(StorageConstants.token, token);
    await setBool(StorageConstants.isLoggedIn, true);
  }
  
  String? getToken() => getString(StorageConstants.token);
  
  bool isLoggedIn() => getBool(StorageConstants.isLoggedIn) ?? false;
  
  Future<void> saveUserData({
    required String userId,
    required String email,
    required String name,
    required String role,
  }) async {
    await setString(StorageConstants.userId, userId);
    await setString(StorageConstants.userEmail, email);
    await setString(StorageConstants.userName, name);
    await setString(StorageConstants.userRole, role);
  }
  
  String? getUserRole() => getString(StorageConstants.userRole);
  
  bool isUserApproved() {
    final role = getUserRole();
    return role == 'approved' || role == 'siswa';
  }
  
  Future<void> logout() async {
    for (var key in StorageConstants.authKeys) {
      await remove(key);
    }
  }
  
  // ═══════════════════════════════════════════
// ONBOARDING HELPERS
// ═══════════════════════════════════════════

bool hasSeenOnboarding() {
  // Gunakan isFirstTime yang sudah ada, tapi logikanya dibalik
  // isFirstTime = true → belum pernah lihat onboarding (first time)
  // isFirstTime = false → sudah pernah lihat onboarding
  final isFirstTime = getBool(StorageConstants.isFirstTime) ?? true;
  return !isFirstTime; // dibalik
}

Future<void> setOnboardingCompleted() async {
  await setBool(StorageConstants.isFirstTime, false);
}
}