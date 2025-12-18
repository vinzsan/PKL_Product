import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/api_service.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/core/constant/api_constants.dart';
import 'package:pkl_hummatech/core/utils/helpers/image_compression_helper.dart';
import 'package:pkl_hummatech/shared/widgets/common/custom_toast.dart';
class DatadiriController extends GetxController {
final ApiService _apiService = Get.find<ApiService>();
final StorageService _storageService = Get.find<StorageService>();
final currentStep = 0.obs;
final totalSteps = 3;
final isSubmitting = false.obs;
final isFotoUploaded = false.obs;
final isCvUploaded = false.obs;
final formKeyDatadiri1 = GlobalKey<FormState>();
final formKeyDatadiri2 = GlobalKey<FormState>();
final formKeyUpfoto = GlobalKey<FormState>();
final namaController = TextEditingController();
final alamatController = TextEditingController();
final noHpController = TextEditingController();
final sekolahController = TextEditingController();
final tempatLahir = ''.obs;
final tanggalLahir = ''.obs;
final nisn = ''.obs;
final jurusan = ''.obs;
final jeniskelamin = ''.obs;
final fotoFile = Rx<dynamic>(null);
final cvFile = Rx<dynamic>(null);
final fotoFileName = ''.obs;
final cvFileName = ''.obs;
@override
void onInit() {
super.onInit();
_validateSession();
}
@override
void onClose() {
namaController.dispose();
alamatController.dispose();
noHpController.dispose();
sekolahController.dispose();
super.onClose();
}
// ✅ IMPROVED SESSION VALIDATION
void _validateSession() {
print('');
print('🔍 ╔═══════════════════════════════════════════════════╗');
print('🔍 ║     DATA DIRI SESSION VALIDATION                 ║');
print('🔍 ╚═══════════════════════════════════════════════════╝');
final token = _storageService.getString('auth_token');
final tempEmail = _storageService.getString('temp_register_email');
final userId = _storageService.getString('temp_user_id');

print('🔑 Token: ${token != null ? '✅ EXISTS (${token.substring(0, 20)}...)' : '❌ MISSING'}');
print('📧 Email: ${tempEmail ?? '❌ MISSING'}');
print('👤 User ID: ${userId ?? '❌ MISSING'}');

if (token == null || token.isEmpty) {
  print('');
  print('❌ CRITICAL: No token found!');
  print('   User must register again.');
  print('🔍 ╚═══════════════════════════════════════════════════╝');
  print('');
  
  Future.delayed(Duration.zero, () {
    CustomToast.showError(
      title: 'Session Tidak Valid',
      message: 'Token tidak ditemukan.\nSilakan daftar ulang.',
    );
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAllNamed(AppRoutes.REGISTER);
    });
  });
  return;
}

print('');
print('✅ Session valid - Token exists');
print('✅ Ready to submit data diri');
print('🔍 ╚═══════════════════════════════════════════════════╝');
print('');
}
void prevStep() {
if (currentStep.value > 0) {
currentStep.value--;
} else {
Get.back();
}
}
Future<void> nextStep() async {
if (currentStep.value == 0 && !_validateStep1()) return;
if (currentStep.value == 1 && !_validateStep2()) return;
if (currentStep.value == 2) {
if (!_validateStep3()) return;
await submitData();
return;
}
FocusManager.instance.primaryFocus?.unfocus();
currentStep.value++;
}
bool _validateStep1() {
if (!formKeyDatadiri1.currentState!.validate()) {
CustomToast.showError(
title: 'Data Tidak Lengkap',
message: 'Mohon lengkapi semua data pada Step 1',
);
return false;
}
return true;
}
bool _validateStep2() {
if (!formKeyDatadiri2.currentState!.validate() ||
tempatLahir.value.isEmpty ||
tanggalLahir.value.isEmpty ||
nisn.value.isEmpty ||
jurusan.value.isEmpty ||
jeniskelamin.value.isEmpty) {
CustomToast.showError(
title: 'Data Tidak Lengkap',
message: 'Mohon lengkapi semua data pada Step 2',
);
return false;
}
return true;
}
bool _validateStep3() {
if (!isFotoUploaded.value || fotoFile.value == null) {
CustomToast.showError(
title: 'Foto Belum Diunggah',
message: 'Silakan unggah foto profil terlebih dahulu',
);
return false;
}
if (!isCvUploaded.value || cvFile.value == null) {
  CustomToast.showError(
    title: 'CV Belum Diunggah',
    message: 'Silakan unggah CV terlebih dahulu',
  );
  return false;
}

return true;
}
// ✅ VALIDATORS
String? validateNama(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Nama tidak boleh kosong';
}
if (value.trim().length < 3) {
return 'Nama minimal 3 karakter';
}
return null;
}
String? validateAlamat(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Alamat tidak boleh kosong';
}
if (value.trim().length < 10) {
return 'Alamat minimal 10 karakter';
}
return null;
}
String? validateNoHp(String? value) {
if (value == null || value.isEmpty) {
return 'Nomor HP tidak boleh kosong';
}
final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
if (digitsOnly.length < 10) {
return 'Nomor HP minimal 10 digit';
}
if (digitsOnly.length > 13) {
return 'Nomor HP maksimal 13 digit';
}
return null;
}
String? validateSekolah(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Sekolah tidak boleh kosong';
}
return null;
}
String? validateTempatLahir(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Tempat lahir wajib diisi';
}
return null;
}
String? validateTanggalLahir(String? value) {
if (value == null || value.isEmpty) {
return 'Tanggal lahir wajib diisi';
}
return null;
}
String? validateNISN(String? value) {
if (value == null || value.isEmpty) {
return 'NISN/NIM wajib diisi';
}
final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');

if (digitsOnly.length < 10) {
  return 'NISN minimal 10 digit';
}

if (digitsOnly.length > 20) {
  return 'NISN maksimal 20 digit';
}

return null;
}
String? validateJenisKelamin(String? value) {
if (value == null || value.isEmpty) {
return 'Jenis kelamin wajib dipilih';
}
return null;
}
String? validateJurusan(String? value) {
if (value == null || value.isEmpty) {
return 'Jurusan wajib dipilih';
}
return null;
}
// ✅ FORMAT PHONE
String formatPhoneNumber(String phone) {
String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');
if (cleaned.startsWith('62')) {
  cleaned = '0${cleaned.substring(2)}';
} else if (!cleaned.startsWith('0')) {
  cleaned = '0$cleaned';
}

return cleaned;
}
String formatJenisKelamin(String value) {
if (value == 'L' || value == 'P') return value;
final lower = value.toLowerCase();
if (lower.contains('laki') || lower == 'l') return 'L';
if (lower.contains('perempuan') || lower == 'p') return 'P';
return 'L';
}
String formatNISN(String nisn) {
final cleaned = nisn.replaceAll(RegExp(r'[^0-9]'), '');
return cleaned;
}
// ✅ ═══════════════════════════════════════════════════════════════════
// ✅ SUBMIT DATA - COMPLETE FIX WITH DEBUG
// ✅ ═══════════════════════════════════════════════════════════════════
Future<void> submitData() async {
print('');
print('🚀 ╔═══════════════════════════════════════════════════╗');
print('🚀 ║         SUBMIT DATA DIRI (CREATE)                ║');
print('🚀 ╚═══════════════════════════════════════════════════╝');
// ✅ STEP 1: VALIDATE TOKEN
final token = _storageService.getString('auth_token');
if (token == null || token.isEmpty) {
  print('❌ CRITICAL: No token in storage!');
  print('🚀 ╚═══════════════════════════════════════════════════╝');
  
  CustomToast.showError(
    title: 'Session Tidak Valid',
    message: 'Token tidak ditemukan.\nSilakan daftar ulang.',
  );
  await Future.delayed(const Duration(seconds: 2));
  Get.offAllNamed(AppRoutes.REGISTER);
  return;
}

print('✅ Token exists: ${token.substring(0, 20)}...');
print('');

// ✅ STEP 2: TRIM ALL TEXT INPUTS
final name = namaController.text.trim();
final alamat = alamatController.text.trim();
final noHp = noHpController.text.trim();
final sekolah = sekolahController.text.trim();

// ✅ STEP 3: VALIDATE REQUIRED FIELDS
if (name.isEmpty || alamat.isEmpty || noHp.isEmpty || sekolah.isEmpty) {
  CustomToast.showError(
    title: 'Data Tidak Lengkap',
    message: 'Mohon lengkapi semua field yang wajib diisi',
  );
  return;
}

isSubmitting.value = true;

try {
  final email = _storageService.getString('temp_register_email') ?? '';
  
  // ✅ STEP 4: FORMAT DATA
  final formattedPhone = formatPhoneNumber(noHp);
  
  if (!formattedPhone.startsWith('0')) {
    throw Exception(
      'Format nomor HP tidak valid.\n\n'
      'Nomor harus dimulai dengan 0\n'
      'Contoh: 081234567890'
    );
  }
  
  if (formattedPhone.length < 10 || formattedPhone.length > 13) {
    throw Exception(
      'Format nomor HP tidak valid.\n\n'
      'Nomor HP harus 10-13 digit\n'
      'Contoh: 081234567890 (12 digit)'
    );
  }

  final formattedGender = formatJenisKelamin(jeniskelamin.value);
  final formattedNISN = formatNISN(nisn.value);
  
  if (formattedNISN.length < 10 || formattedNISN.length > 20) {
    throw Exception(
      'NISN tidak valid!\n\n'
      'NISN harus 10-20 digit angka.\n'
      'Saat ini: ${formattedNISN.length} digit'
    );
  }

  // ✅ STEP 5: BUILD PAYLOAD
  final Map<String, dynamic> fields = {
    'nama': name,
    'telepon': formattedPhone,
    'alamat': alamat,
    'jenis_kelamin': formattedGender,
    'tempat_lahir': tempatLahir.value,
    'tanggal_lahir': tanggalLahir.value,
    'nomor_identitas': formattedNISN,
    'sekolah': sekolah,
    'jurusan': jurusan.value,
  };

  print('📦 Payload Fields:');
  fields.forEach((key, value) {
    print('   $key: $value');
  });
  print('');

  final Map<String, dynamic> files = {};
  
  // ✅ STEP 6: PREPARE FILES WITH COMPRESSION
  if (fotoFile.value != null) {
    print('📸 Preparing profile photo...');
    
    if (kIsWeb && fotoFile.value is Uint8List) {
      final bytes = fotoFile.value as Uint8List;
      final compressed = await ImageCompressionHelper.compressImageBytes(bytes);
      
      files['profile'] = {
        'bytes': compressed ?? bytes,
        'filename': fotoFileName.value,
      };
      print('   ✅ Photo ready (Web, ${((compressed ?? bytes).length / 1024).toStringAsFixed(2)} KB)');
      
    } else if (fotoFile.value is File) {
      final file = fotoFile.value as File;
      final compressed = await ImageCompressionHelper.compressImageFile(file);
      
      files['profile'] = compressed ?? file;
      final size = await (compressed ?? file).length();
      print('   ✅ Photo ready (Mobile, ${(size / 1024).toStringAsFixed(2)} KB)');
    }
  }

  if (cvFile.value != null) {
    print('📄 Preparing CV...');
    
    if (kIsWeb && cvFile.value is Uint8List) {
      files['cv'] = {
        'bytes': cvFile.value as Uint8List,
        'filename': cvFileName.value,
      };
      print('   ✅ CV ready (Web)');
    } else if (cvFile.value is File) {
      files['cv'] = cvFile.value as File;
      print('   ✅ CV ready (Mobile)');
    }
  }
  
  print('📦 Files prepared: ${files.keys.toList()}');
  print('');

  // ✅ ═══════════════════════════════════════════════════════════
  // ✅ STEP 7: SEND REQUEST (POST untuk CREATE)
  // ✅ ═══════════════════════════════════════════════════════════
  
  print('🚀 Sending POST multipart request (CREATE)');
  print('📍 Endpoint: ${ApiConstants.completeProfile}');
  print('🔗 Full URL: ${ApiConstants.getFullUrl(ApiConstants.completeProfile)}');
  print('');
  
  final response = await _apiService.postMultipart(
    ApiConstants.completeProfile, // ✅ '/peserta/peserta' (tanpa ID)
    fields: fields,
    files: files,
  );

  print('');
  print('✅ ╔═══════════════════════════════════════════════════╗');
  print('✅ ║              SUCCESS!                            ║');
  print('✅ ╚═══════════════════════════════════════════════════╝');
  print('   Message: ${response['message']}');
  print('   Code: ${response['meta']?['code'] ?? 'N/A'}');
  print('🚀 ╚═══════════════════════════════════════════════════╝');
  print('');

  // ✅ STEP 8: CLEANUP
  await _storageService.remove('temp_register_email');
  await _storageService.remove('temp_user_id');
  await _storageService.saveString('saved_email', email);
  await _storageService.logout();
  
  CustomToast.showSuccess(
    title: 'Berhasil!',
    message: 'Data diri berhasil disimpan',
  );
  
  await Future.delayed(const Duration(seconds: 2));
  Get.offAllNamed(AppRoutes.LOGIN);

} catch (e) {
  print('');
  print('❌ ╔═══════════════════════════════════════════════════╗');
  print('❌ ║           SUBMIT ERROR                           ║');
  print('❌ ╚═══════════════════════════════════════════════════╝');
  print('❌ Error: $e');
  print('❌ ╚═══════════════════════════════════════════════════╝');
  print('');
  
  final errorData = _parseError(e.toString());
  
  CustomToast.showError(
    title: errorData['title']!,
    message: errorData['message']!,
    duration: const Duration(seconds: 6),
  );
} finally {
  isSubmitting.value = false;
}
}
// ✅ PARSE ERROR MESSAGES
Map<String, String> _parseError(String error) {
final errorLower = error.toLowerCase();
// 405 Method Not Allowed
if (errorLower.contains('405') || errorLower.contains('method not allowed')) {
  return {
    'title': 'Method Tidak Diizinkan',
    'message': 'Terjadi kesalahan teknis.\nSilakan coba lagi atau hubungi admin.',
  };
}

// Token errors
if (errorLower.contains('unauthorized') || errorLower.contains('401')) {
  return {
    'title': 'Token Tidak Valid',
    'message': 'Session berakhir atau token invalid.\nSilakan daftar ulang.',
  };
}

// Phone errors
if (errorLower.contains('telepon') || errorLower.contains('phone')) {
  return {
    'title': 'Format Nomor HP Salah',
    'message': 'Gunakan format: 081234567890\n(10-13 digit, dimulai 08)',
  };
}

// NISN errors
if (errorLower.contains('nisn') || 
    errorLower.contains('nomor_identitas') || 
    errorLower.contains('nomor identitas')) {
  return {
    'title': 'NISN Tidak Valid',
    'message': 'NISN harus 10-20 digit angka\nContoh: 1234567890',
  };
}

// Connection errors
if (errorLower.contains('socketexception') ||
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

// Default
String cleanError = error
    .replaceAll('Exception:', '')
    .replaceAll('Exception', '')
    .trim();

if (cleanError.length > 150) {
  cleanError = 'Terjadi kesalahan. Silakan coba lagi.';
}

return {
  'title': 'Gagal Menyimpan Data',
  'message': cleanError.isNotEmpty ? cleanError : 'Gagal menyimpan data.',
};
}
// ✅ EVENT HANDLERS
void onTempatLahirChanged(String value) => tempatLahir.value = value.trim();
void onTanggalLahirChanged(String value) => tanggalLahir.value = value;
void onNisnChanged(String value) => nisn.value = value;
void onJurusanChanged(String value) => jurusan.value = value;
void onJeniskelaminChanged(String value) => jeniskelamin.value = value;
void onFotoUploaded(dynamic file, String fileName) {
fotoFile.value = file;
fotoFileName.value = fileName;
isFotoUploaded.value = true;
print('✅ Foto uploaded: $fileName');
}
void onCvUploaded(dynamic file, String fileName) {
cvFile.value = file;
cvFileName.value = fileName;
isCvUploaded.value = true;
print('✅ CV uploaded: $fileName');
}
}