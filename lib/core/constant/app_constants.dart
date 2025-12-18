import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  // App Info (dari .env)
  static String get appName => 
      dotenv.env['APP_NAME'] ?? 'PKL Hummatech';
  
  static String get appVersion => 
      dotenv.env['APP_VERSION'] ?? '1.0.0';
  
  // User Roles
  static const String rolePending = 'pending';
  static const String roleApproved = 'approved';
  static const String roleSiswa = 'siswa';
  
  // Genders
  static const String genderMale = 'Laki-laki';
  static const String genderFemale = 'Perempuan';
  
  // Status
  static const String statusActive = 'active';
  static const String statusInactive = 'inactive';
  static const String statusPending = 'pending';
  static const String statusApproved = 'approved';
  static const String statusRejected = 'rejected';
}
