import 'package:pkl_hummatech/data/models/auth/user_model.dart';

/// ✅ Profile Response Model - Sesuai API Response
/// 
/// API Response Format:
/// ```json
/// {
///   "meta": {
///     "code": 200,
///     "status": "success",
///     "message": "Data Peserta Berhasil Ditampilkan"
///   },
///   "data": { UserModel }
/// }
/// ```
class ProfileResponse {
  final int? code;
  final String? status;
  final String? message;
  final Map<String, List<String>>? errors;
  final UserModel? data;

  ProfileResponse({
    this.code,
    this.status,
    this.message,
    this.errors,
    this.data,
  });

  /// ✅ SUCCESS GETTER
  bool get success => status == 'success' && code == 200;

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    // Parse errors jika ada
    final Map<String, List<String>> errors = {};
    
    // Check if meta contains error details
    if (json['meta'] != null) {
      final meta = json['meta'] as Map<String, dynamic>;
      
      // Some API might put errors inside meta
      if (meta['errors'] != null && meta['errors'] is Map) {
        (meta['errors'] as Map).forEach((key, value) {
          if (value is List) {
            errors[key] = List<String>.from(value);
          } else if (value is String) {
            errors[key] = [value];
          }
        });
      }
    }

    return ProfileResponse(
      code: json['meta']?['code'],
      status: json['meta']?['status'],
      message: json['meta']?['message'],
      errors: errors.isNotEmpty ? errors : null,
      data: json['data'] != null ? UserModel.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'meta': {
        'code': code,
        'status': status,
        'message': message,
        if (errors != null) 'errors': errors,
      },
      'data': data?.toJson(),
    };
  }
}