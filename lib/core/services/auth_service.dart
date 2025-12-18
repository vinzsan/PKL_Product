import 'package:get/get.dart';
import 'package:pkl_hummatech/core/services/api_service.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/core/constant/api_constants.dart';
import 'package:pkl_hummatech/data/models/common/api_response.dart';
import 'package:pkl_hummatech/data/models/auth/login_response.dart';
import 'package:pkl_hummatech/data/models/auth/register_response.dart';

// ═══════════════════════════════════════════════════════════════════
// ✅ CHANGE PASSWORD RESPONSE MODEL
// ═══════════════════════════════════════════════════════════════════
class ChangePasswordResponse {
  final int? code;
  final String? status;
  final String? message;
  final dynamic data;

  ChangePasswordResponse({
    this.code,
    this.status,
    this.message,
    this.data,
  });

  // ✅ SUCCESS GETTER - CRITICAL!
  bool get success => status == 'success' && code == 200;

  factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) {
    return ChangePasswordResponse(
      code: json['meta']?['code'],
      status: json['meta']?['status'],
      message: json['meta']?['message'],
      data: json['data'],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
// AUTH SERVICE
// ═══════════════════════════════════════════════════════════════════
class AuthService {
  final ApiService _api = Get.find<ApiService>();
  final StorageService _storage = Get.find<StorageService>();
  
  // ═══════════════════════════════════════════
  // LOGIN
  // ═══════════════════════════════════════════
  
  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      print('📤 Sending login request...');
      print('📧 Email: $email');
      
      final response = await _api.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );
      
      print('📥 Raw Login Response: $response');
      
      // Parse response
      final loginResponse = LoginResponse.fromJson(response);
      
      // ✅ Validate and save token
      if (loginResponse.token == null || loginResponse.token!.isEmpty) {
        print('❌ ERROR: No token in login response!');
        throw Exception('Token tidak ditemukan dalam response');
      }
      
      await _storage.saveToken(loginResponse.token!);
      print('✅ Token saved: ${loginResponse.token!.substring(0, 20)}...');
      
      // ✅ Save user data
      if (loginResponse.user != null) {
        final user = loginResponse.user!;
        await _storage.saveUserData(
          userId: user.id ?? '',
          email: user.email ?? email,
          name: user.name ?? '',
          role: user.role ?? 'pending',
        );
        print('✅ User data saved');
        print('   - User ID: ${user.id}');
        print('   - Email: ${user.email}');
        print('   - Name: ${user.name}');
        print('   - Role: ${user.role}');
      } else {
        print('⚠️ No user data in login response');
      }
      
      return loginResponse;
    } catch (e) {
      print('❌ Login error: $e');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // REGISTER (Step 1 - No Token)
  // ═══════════════════════════════════════════
  
  Future<RegisterResponse> register({
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      print('');
      print('🚀 ============================================');
      print('🚀 REGISTER API CALL (NO TOKEN FLOW)');
      print('🚀 ============================================');
      print('📧 Email: $email');
      print('🔒 Password length: ${password.length}');
      
      // ✅ CALL API
      final response = await _api.post(
        ApiConstants.register,
        data: {
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
      
      print('📥 Response received');
      
      // ✅ PARSE RESPONSE (token optional!)
      final registerResponse = RegisterResponse.fromJson(response);
      
      print('');
      print('🔍 VALIDATION:');
      print('✅ Success: ${registerResponse.success}');
      print('📝 Message: ${registerResponse.message}');
      print('🔑 Has Token: ${registerResponse.hasValidToken}');
      print('👤 Has User: ${registerResponse.hasValidUser}');
      
      // ✅ NO TOKEN REQUIRED untuk flow ini!
      if (!registerResponse.hasValidToken) {
        print('ℹ️ No token in response (expected for this flow)');
      }
      
      // ✅ User data minimal validation
      if (registerResponse.user == null) {
        print('⚠️ No user data in response');
      } else {
        print('👤 User Email: ${registerResponse.user!.email}');
        print('👤 User ID: ${registerResponse.user!.id}');
      }
      
      print('✅ Register completed successfully');
      print('🚀 ============================================');
      print('');
      
      return registerResponse;
      
    } catch (e, stackTrace) {
      print('');
      print('❌ ============================================');
      print('❌ REGISTER ERROR');
      print('❌ ============================================');
      print('❌ Error: $e');
      print('❌ Stack: $stackTrace');
      print('❌ ============================================');
      print('');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // ASSIGN ROLE (Step 2 - Gets Token!)
  // ═══════════════════════════════════════════
  
  Future<RegisterResponse> assignRole({
    required String userId,
    required String role,
  }) async {
    try {
      print('');
      print('👤 ═══════════════════════════════════════════════════════');
      print('👤 ASSIGN ROLE API CALL');
      print('👤 ═══════════════════════════════════════════════════════');
      print('👤 User ID: $userId');
      print('🏷️  Role: $role');
      print('📍 Endpoint: /assign/$role');
      print('');

      // ✅ CALL ASSIGN ROLE API
      final response = await _api.post(
        '/assign/$role',
        data: {
          'id_user': userId,
        },
      );

      print('📦 Assign Role Response received');
      
      // ✅ PARSE RESPONSE
      final assignResponse = RegisterResponse.fromJson(response);

      print('');
      print('🔍 VALIDATION:');
      print('✅ Success: ${assignResponse.success}');
      print('📝 Message: ${assignResponse.message}');
      print('🔑 Has Token: ${assignResponse.hasValidToken}');
      print('👤 Has User: ${assignResponse.hasValidUser}');
      
      if (assignResponse.hasValidToken && assignResponse.token != null) {
        print('');
        print('🔑 TOKEN RECEIVED:');
        print('   Token: ${assignResponse.token!.substring(0, 20)}...');
        print('   Length: ${assignResponse.token!.length} characters');
      } else {
        print('');
        print('⚠️ WARNING: No token in assign role response!');
      }
      
      if (assignResponse.user != null) {
        print('');
        print('👤 USER DATA:');
        print('   User ID: ${assignResponse.user!.id}');
        print('   Email: ${assignResponse.user!.email}');
        print('   Role: ${assignResponse.user!.role}');
      }
      
      print('');
      print('✅ Assign role completed successfully');
      print('👤 ═══════════════════════════════════════════════════════');
      print('');

      return assignResponse;
      
    } catch (e, stackTrace) {
      print('');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ ASSIGN ROLE ERROR');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ Error: $e');
      print('❌ Stack: $stackTrace');
      print('❌ ═══════════════════════════════════════════════════════');
      print('');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // SEND OTP (Forgot Password)
  // ═══════════════════════════════════════════
  
  Future<ApiResponse<Map<String, dynamic>>> sendOtp({
    required String email,
  }) async {
    try {
      print('📤 Sending OTP to: $email');
      
      final response = await _api.post(
        ApiConstants.sendOtp,
        data: {
          'email': email,
        },
      );
      
      print('✅ OTP sent successfully');
      
      return ApiResponse<Map<String, dynamic>>.fromJson(
        response,
        (data) => data as Map<String, dynamic>,
      );
    } catch (e) {
      print('❌ Send OTP error: $e');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // VERIFY OTP
  // ═══════════════════════════════════════════
  
  Future<ApiResponse<Map<String, dynamic>>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      print('📤 Verifying OTP...');
      print('📧 Email: $email');
      print('🔢 OTP: $otp');
      
      final response = await _api.post(
        ApiConstants.verifyOtp,
        data: {
          'email': email,
          'otp': otp,
        },
      );
      
      print('✅ OTP verified successfully');
      
      return ApiResponse<Map<String, dynamic>>.fromJson(
        response,
        (data) => data as Map<String, dynamic>,
      );
    } catch (e) {
      print('❌ Verify OTP error: $e');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // RESET PASSWORD (New Password)
  // ═══════════════════════════════════════════
  
  Future<ApiResponse<Map<String, dynamic>>> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    try {
      print('📤 Resetting password...');
      print('📧 Email: $email');
      
      final response = await _api.post(
        ApiConstants.resetPassword,
        data: {
          'email': email,
          'otp': otp,
          'new_password': newPassword,
          'new_password_confirmation': newPasswordConfirmation,
        },
      );
      
      print('✅ Password reset successfully');
      
      return ApiResponse<Map<String, dynamic>>.fromJson(
        response,
        (data) => data as Map<String, dynamic>,
      );
    } catch (e) {
      print('❌ Reset Password error: $e');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // ✅✅✅ CHANGE PASSWORD - FIXED! ✅✅✅
  // ═══════════════════════════════════════════
  
  /// Change Password
  /// 
  /// Endpoint: POST /api/user/change-password
  /// 
  /// Required Parameters:
  /// - oldPassword: Kata sandi lama
  /// - newPassword: Kata sandi baru
  /// - newPasswordConfirmation: Konfirmasi kata sandi baru (opsional)
  /// 
  /// Returns: ChangePasswordResponse dengan success getter
  Future<ChangePasswordResponse> changePassword({
    required String oldPassword,
    required String newPassword,
    String? newPasswordConfirmation,
  }) async {
    try {
      print('');
      print('🔐 ═══════════════════════════════════════════════════════');
      print('🔐 CHANGE PASSWORD API CALL');
      print('🔐 ═══════════════════════════════════════════════════════');
      print('📍 Endpoint: ${ApiConstants.changePassword}');
      print('🔒 Old password length: ${oldPassword.length}');
      print('🔒 New password length: ${newPassword.length}');
      
      final response = await _api.post(
        ApiConstants.changePassword,
        data: {
          // ✅ FIXED: API menggunakan 'old_password' bukan 'current_password'
          'old_password': oldPassword,
          'new_password': newPassword,
          'new_password_confirmation': newPasswordConfirmation ?? newPassword,
        },
      );
      
      print('📥 Change password response received');
      
      // ✅ Parse to ChangePasswordResponse
      final changePassResponse = ChangePasswordResponse.fromJson(response);
      
      print('');
      print('🔍 VALIDATION:');
      print('✅ Success: ${changePassResponse.success}');
      print('📝 Message: ${changePassResponse.message}');
      print('📊 Code: ${changePassResponse.code}');
      print('📊 Status: ${changePassResponse.status}');
      
      if (changePassResponse.success) {
        print('✅ Password changed successfully');
      } else {
        print('⚠️ Change password failed');
      }
      
      print('🔐 ═══════════════════════════════════════════════════════');
      print('');
      
      return changePassResponse;
      
    } catch (e, stackTrace) {
      print('');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ CHANGE PASSWORD ERROR');
      print('❌ ═══════════════════════════════════════════════════════');
      print('❌ Error: $e');
      print('❌ Stack: $stackTrace');
      print('❌ ═══════════════════════════════════════════════════════');
      print('');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // LOGOUT
  // ═══════════════════════════════════════════
  
  Future<void> logout() async {
    try {
      print('📤 Logging out...');
      
      // Try to call logout endpoint (optional)
      try {
        await _api.post(ApiConstants.logout);
        print('✅ Logout API called successfully');
      } catch (e) {
        print('⚠️ Logout API call failed (proceeding anyway): $e');
      }
      
      // Clear local storage
      await _storage.logout();
      print('✅ Local storage cleared');
      print('✅ Logout complete');
    } catch (e) {
      print('❌ Logout error: $e');
      rethrow;
    }
  }
  
  // ═══════════════════════════════════════════
  // CHECK STATUS
  // ═══════════════════════════════════════════
  
  bool isLoggedIn() {
    final loggedIn = _storage.isLoggedIn();
    print('🔐 Is logged in: $loggedIn');
    return loggedIn;
  }
  
  bool isUserApproved() {
    final approved = _storage.isUserApproved();
    print('✅ Is user approved: $approved');
    return approved;
  }
  
  String? getToken() {
    final token = _storage.getToken();
    if (token != null) {
      print('🔑 Token exists: ${token.substring(0, 20)}...');
    } else {
      print('❌ No token found');
    }
    return token;
  }
  
  String? getUserRole() {
    final role = _storage.getUserRole();
    print('👤 User role: $role');
    return role;
  }
}