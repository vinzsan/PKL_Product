import 'package:flutter_dotenv/flutter_dotenv.dart';

/// API Constants - Complete Endpoints for Peserta Role
class ApiConstants {
  // ═══════════════════════════════════════════
  // BASE URL (dari .env)
  // ═══════════════════════════════════════════
  static String get baseUrl => 
      dotenv.env['API_BASE_URL'] ?? 'https://apidev-pkl.hummatech.com/api';
  
  static String get cmsUrl => 
      dotenv.env['CMS_BASE_URL'] ?? 'https://cmsdev-pkl.hummatech.com';
  
  // ═══════════════════════════════════════════
  // GOOGLE OAUTH
  // ═══════════════════════════════════════════
  static String get googleClientIdWeb => 
      dotenv.env['GOOGLE_CLIENT_ID_WEB'] ?? '';
  
  static String get googleClientIdMobile => 
      dotenv.env['GOOGLE_CLIENT_ID_MOBILE'] ?? '';
  
  // ═══════════════════════════════════════════
  // TIMEOUT
  // ═══════════════════════════════════════════
  static const Duration connectionTimeout = Duration(seconds: 60);
  static const Duration receiveTimeout = Duration(seconds: 60);
  
  // ═══════════════════════════════════════════
  // AUTHENTICATION ENDPOINTS
  // ═══════════════════════════════════════════
  static const String login = '/login';
  static const String register = '/register';
  static const String logout = '/logout';
  
  // ✅ Role Assignment - Dynamic (peserta, mentor, admin, etc.)
  static String assignRole(String role) => '/assign/$role';
  
  // Forgot Password Flow
  static const String sendOtp = '/send-otp';
  static const String verifyOtp = '/verify-otp';
  static const String resetPassword = '/new-password';
  static const String resendOtp = '/send-otp';
  
  // ═══════════════════════════════════════════
  // PROFILE ENDPOINTS - ✅✅✅ FIXED! ✅✅✅
  // ═══════════════════════════════════════════
  
  // Get Profile Detail
  static const String profileDetail = '/peserta/detail';
  
  // ✅✅✅ CRITICAL FIX: ENDPOINT YANG BENAR! ✅✅✅
  // Backend konfirmasi: endpoint cuma /peserta (bukan /peserta/peserta)
  
  // COMPLETE PROFILE (CREATE) - POST /api/peserta
  static const String completeProfile = '/peserta';
  
  // UPDATE PROFILE - PUT /api/peserta/{id}
  static String updateProfile(String userId) => '/peserta/$userId';
  
  // Upload Profile Photo Only
  static String uploadProfilePhoto(String userId) => '/peserta/foto/$userId';
  
  // Change Password
  static const String changePassword = '/user/change-password';
  
  // Check Profile Completion Status
  static const String isCompleteProfile = '/peserta/complete/peserta';
  static const String isMagang = '/peserta/complete/magang';
  static const String isLowongan = '/peserta/complete/lowongan';
  
  // ═══════════════════════════════════════════
  // DASHBOARD & REKAP ENDPOINTS
  // ═══════════════════════════════════════════
  static const String dashboardRekap = '/peserta/rekap';
  static const String routePeserta = '/route-peserta';
  
  // ═══════════════════════════════════════════
  // LOWONGAN ENDPOINTS
  // ═══════════════════════════════════════════
  static const String lowonganAll = '/lowongan-all';
  static const String lowongan = '/lowongan';
  static const String lowonganRekomendasi = '/lowongan/rekomendasi';
  static String lowonganDetail(String id) => '/lowongan/$id';
  
  // ═══════════════════════════════════════════
  // MAGANG (Apply Lowongan)
  // ═══════════════════════════════════════════
  
  // Apply Magang
  static const String applyMagang = '/apply-magang';
  
  // Magang Detail
  static String magangDetail(String id) => '/magang/$id';
  
  // ═══════════════════════════════════════════
  // KEHADIRAN/ABSENSI ENDPOINTS
  // ═══════════════════════════════════════════
  
  // Rekap Kehadiran
  static const String rekapKehadiran = '/peserta/kehadiran/rekap/kehadiran';
  
  // Cetak PDF Kehadiran
  static const String cetakKehadiranPdf = '/peserta/kehadiran/kehadiran/cetak';
  
  // Absen RFID (if needed)
  static const String absenRfid = '/absen/rfid';
  
  // ═══════════════════════════════════════════
  // JURNAL ENDPOINTS
  // ═══════════════════════════════════════════
  
  // List & CRUD Jurnal
  static const String jurnalList = '/peserta/peserta-jurnal';
  static const String jurnalCreate = '/peserta/peserta-jurnal';
  static String jurnalDetail(String id) => '/peserta/peserta-jurnal/$id';
  static String jurnalUpdate(String id) => '/peserta/peserta-jurnal/$id';
  static String jurnalDelete(String id) => '/peserta/peserta-jurnal/$id';
  
  // ═══════════════════════════════════════════
  // IZIN ENDPOINTS
  // ═══════════════════════════════════════════
  
  // List & CRUD Izin
  static const String izinList = '/peserta/peserta-izin';
  static const String izinCreate = '/peserta/peserta-izin';
  static String izinDetail(String id) => '/peserta/peserta-izin/$id';
  static String izinUpdate(String id) => '/peserta/peserta-izin/$id';
  
  // ═══════════════════════════════════════════
  // PRESENTASI ENDPOINTS
  // ═══════════════════════════════════════════
  
  // Jadwal & Riwayat Presentasi
  static const String jadwalPresentasi = '/peserta/presentasi';
  static const String riwayatPresentasi = '/peserta/riwayat-presentasi';
  static const String applyPresentasi = '/peserta/riwayat-presentasi';
  
  // ═══════════════════════════════════════════
  // NOTIFIKASI ENDPOINTS
  // ═══════════════════════════════════════════
  
  // All Notifications
  static const String notifikasiAll = '/peserta/notifikasi/all';
  
  // Specific Notifications
  static const String notifikasiJurnal = '/peserta/notifikasi/jurnal';
  static const String notifikasiPresentasi = '/peserta/notifikasi/presentasi';
  static const String notifikasiPiket = '/peserta/notifikasi/piket';
  
  // Mark as Read
  static const String notifikasiReadAll = '/peserta/notifikasi/read-all';
  static String notifikasiRead(String id) => '/peserta/notifikasi/read/$id';
  
  // ═══════════════════════════════════════════
  // JURUSAN ENDPOINTS
  // ═══════════════════════════════════════════
  static const String jurusanList = '/peserta/peserta-jurusan';
  static const String jurusanCreate = '/peserta/peserta-jurusan';
  static String jurusanDetail(int id) => '/peserta/peserta-jurusan/$id';
  static String jurusanUpdate(int id) => '/peserta/peserta-jurusan/$id';
  static String jurusanDelete(int id) => '/peserta/peserta-jurusan/$id';
  
  // ═══════════════════════════════════════════
  // RFID ENDPOINTS
  // ═══════════════════════════════════════════
  static const String rfidList = '/peserta/peserta-rfid';
  static const String rfidCreate = '/peserta/peserta-rfid';
  static String rfidUpdate(String id) => '/peserta/peserta-rfid/$id';
  
  // ═══════════════════════════════════════════
  // PROJECT ENDPOINTS (if available)
  // ═══════════════════════════════════════════
  static const String projects = '/projects';
  
  // ═══════════════════════════════════════════
  // HELPER METHODS
  // ═══════════════════════════════════════════
  
  /// Get full URL for endpoint
  static String getFullUrl(String endpoint) {
    // Remove /api if it already exists in endpoint
    if (endpoint.startsWith('/api')) {
      endpoint = endpoint.replaceFirst('/api', '');
    }
    
    // If baseUrl already contains /api, don't duplicate
    if (baseUrl.endsWith('/api')) {
      return '$baseUrl$endpoint';
    }
    
    return '$baseUrl$endpoint';
  }
  
  /// Get CMS full URL
  static String getCmsUrl(String path) {
    return '$cmsUrl$path';
  }
}