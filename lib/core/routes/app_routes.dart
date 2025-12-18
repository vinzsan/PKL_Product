// ignore_for_file: constant_identifier_names

part of 'app_pages.dart';

abstract class AppRoutes {
  AppRoutes._();

  // ==================== AUTH ROUTES ====================
  static const SPLASH = _Paths.SPLASH;
  static const ONBOARDING1 = _Paths.ONBOARDING1;
  static const ONBOARDING2 = _Paths.ONBOARDING2;
  static const LOGIN = _Paths.LOGIN;
  static const REGISTER = _Paths.REGISTER;
  static const DATA_DIRI = _Paths.DATA_DIRI;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;
  static const VERIFY_OTP = _Paths.VERIFY_OTP;
  static const RESET_PASSWORD = _Paths.RESET_PASSWORD;

  // ==================== MAIN WRAPPER ====================
  static const MAIN = _Paths.MAIN;
  static const MAIN_UNAPPROVED = _Paths.MAIN_UNAPPROVED;
  static const DASHBOARD = _Paths.DASHBOARD;
  static const MAIN_APPROVED = _Paths.MAIN_APPROVED;

  // ==================== USER BELUM APPROVED ROUTES ====================
  static const HOME = _Paths.HOME;
  static const SEARCH = _Paths.SEARCH;
  static const FILTER = _Paths.FILTER;
  static const LOWONGAN = _Paths.LOWONGAN;
  
  // Apply Job & Detail
  static const DETAIL_LOWONGAN = _Paths.DETAIL_LOWONGAN;
  static const PERNYATAAN_DIRI = _Paths.PERNYATAAN_DIRI;
  static const APPLY_SUCCESS = _Paths.APPLY_SUCCESS;
  static const APPLY_JOB = _Paths.APPLY_JOB; // Deprecated, gunakan DETAIL_LOWONGAN
  static const APPLIED_JOBS = _Paths.APPLIED_JOBS;
  
  // ==================== USER SUDAH APPROVED ROUTES ====================
  static const DASHBOARD_HOME = _Paths.DASHBOARD_HOME;
  
  // Project
  static const PROJECT = _Paths.PROJECT;
  static const ROUTE_PROJECT = _Paths.ROUTE_PROJECT;
  static const DETAIL_PROJECT = _Paths.DETAIL_PROJECT;
  static const REVISI = _Paths.REVISI;
  
  // Presentasi
  static const PRESENTASI = _Paths.PRESENTASI;
  static const RIWAYAT_PRESENTASI = _Paths.RIWAYAT_PRESENTASI;
  
  // Jurnal
  static const JURNAL = _Paths.JURNAL;
  static const TAMBAH_JURNAL = _Paths.TAMBAH_JURNAL;
  static const DETAIL_JURNAL = _Paths.DETAIL_JURNAL;
  
  // ✅ ABSENSI - TAMBAHKAN ROUTE YANG HILANG
  static const ABSENSI = _Paths.ABSENSI;
  static const BUKTI_ABSEN = _Paths.BUKTI_ABSEN; // ✅ NEW
  static const DETAIL_IZIN = _Paths.DETAIL_IZIN; // ✅ NEW
  static const UPLOAD_IZIN_ABSEN = _Paths.UPLOAD_IZIN_ABSEN;
  
  // Piket
  static const PIKET = _Paths.PIKET;
  
  // Notification
  static const NOTIFICATION = _Paths.NOTIFICATION;

  // ==================== PROFILE ROUTES (SHARED) ====================
  static const PROFILE = _Paths.PROFILE;
  static const DETAIL_PRIBADI = _Paths.DETAIL_PRIBADI;
  static const DATA_PRIBADI = _Paths.DATA_PRIBADI;
  static const NOTIFICATION_SETTINGS = _Paths.NOTIFICATION_SETTINGS;
  static const CHANGE_PASSWORD = _Paths.CHANGE_PASSWORD;
}

abstract class _Paths {
  _Paths._();

  // ==================== AUTH PATHS ====================
  static const SPLASH = '/splash';
  static const ONBOARDING1 = '/onboarding1';
  static const ONBOARDING2 = '/onboarding2';
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const DATA_DIRI = '/data-diri';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const VERIFY_OTP = '/verify-otp';
  static const RESET_PASSWORD = '/reset-password';

  // ==================== MAIN WRAPPER PATHS ====================
  static const MAIN = '/main';
  static const MAIN_UNAPPROVED = '/main-unapproved';
  static const DASHBOARD = '/dashboard';
  static const MAIN_APPROVED = '/main-approved';

  // ==================== USER BELUM APPROVED PATHS ====================
  static const HOME = '/home';
  static const SEARCH = '/search';
  static const FILTER = '/filter';
  static const LOWONGAN = '/lowongan';
  
  // Detail & Apply
  static const DETAIL_LOWONGAN = '/detail-lowongan';
  static const PERNYATAAN_DIRI = '/pernyataan-diri';
  static const APPLY_SUCCESS = '/apply-success';
  static const APPLY_JOB = '/apply-job'; // Deprecated
  static const APPLIED_JOBS = '/applied-jobs';

  // ==================== USER SUDAH APPROVED PATHS ====================
  static const DASHBOARD_HOME = '/dashboard-home';
  
  // Project
  static const PROJECT = '/project';
  static const ROUTE_PROJECT = '/route-project';
  static const DETAIL_PROJECT = '/detail-project';
  static const REVISI = '/revisi';
  
  // Presentasi
  static const PRESENTASI = '/presentasi';
  static const RIWAYAT_PRESENTASI = '/riwayat-presentasi';
  
  // Jurnal
  static const JURNAL = '/jurnal';
  static const TAMBAH_JURNAL = '/tambah-jurnal';
  static const DETAIL_JURNAL = '/detail-jurnal';
  
  // ✅ ABSENSI - TAMBAHKAN PATH YANG HILANG
  static const ABSENSI = '/absensi';
  static const BUKTI_ABSEN = '/bukti-absen'; // ✅ NEW
  static const DETAIL_IZIN = '/detail-izin'; // ✅ NEW
  static const UPLOAD_IZIN_ABSEN = '/upload-izin-absen';
  
  // Piket
  static const PIKET = '/piket';
  
  // Notification
  static const NOTIFICATION = '/notification';

  // ==================== PROFILE PATHS (SHARED) ====================
  static const PROFILE = '/profile';
  static const DETAIL_PRIBADI = '/detail-pribadi';
  static const DATA_PRIBADI = '/data-pribadi';
  static const NOTIFICATION_SETTINGS = '/notification-settings';
  static const CHANGE_PASSWORD = '/change-password';
}