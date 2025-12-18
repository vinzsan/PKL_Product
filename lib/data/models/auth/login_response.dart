import 'package:pkl_hummatech/data/models/auth/user_model.dart';

class LoginResponse {
  final bool? success;
  final String? message;
  final String? token;
  final UserModel? user;

  LoginResponse({
    this.success,
    this.message,
    this.token,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    print('');
    print('🔍 ═══════════════════════════════════════════');
    print('🔍 LOGIN RESPONSE PARSER - DETAILED DEBUG');
    print('🔍 ═══════════════════════════════════════════');
    print('📋 Root Keys: ${json.keys.toList()}');
    print('');
    
    // ✅ EXTRACT META
    Map<String, dynamic>? meta;
    if (json['meta'] != null && json['meta'] is Map) {
      meta = json['meta'] as Map<String, dynamic>;
      print('✅ Meta: ${meta.keys.toList()}');
    }
    
    // ✅ EXTRACT DATA
    Map<String, dynamic>? dataObject;
    
    if (json['data'] != null && json['data'] is Map) {
      final outerData = json['data'] as Map<String, dynamic>;
      
      if (outerData['data'] != null && outerData['data'] is Map) {
        dataObject = outerData['data'] as Map<String, dynamic>;
        print('✅ Nested data.data');
      } else {
        dataObject = outerData;
        print('✅ Single data level');
      }
    }
    
    // ✅ EXTRACT TOKEN - Same multi-strategy as register
    String? extractedToken;
    
    // Check dataObject
    if (dataObject != null) {
      final tokenFields = ['token', 'access_token', 'bearer_token', 'auth_token'];
      for (final field in tokenFields) {
        if (dataObject[field] != null && dataObject[field].toString().isNotEmpty) {
          extractedToken = dataObject[field].toString();
          print('✅ Token in dataObject["$field"]');
          break;
        }
      }
    }
    
    // Check root
    if (extractedToken == null) {
      final tokenFields = ['token', 'access_token', 'bearer_token', 'auth_token'];
      for (final field in tokenFields) {
        if (json[field] != null && json[field].toString().isNotEmpty) {
          extractedToken = json[field].toString();
          print('✅ Token at root["$field"]');
          break;
        }
      }
    }
    
    // Check meta
    if (extractedToken == null && meta != null) {
      final tokenFields = ['token', 'access_token', 'bearer_token', 'auth_token'];
      for (final field in tokenFields) {
        if (meta[field] != null && meta[field].toString().isNotEmpty) {
          extractedToken = meta[field].toString();
          print('✅ Token in meta["$field"]');
          break;
        }
      }
    }
    
    // Check outer data
    if (extractedToken == null && json['data'] != null && json['data'] is Map) {
      final outerData = json['data'] as Map<String, dynamic>;
      final tokenFields = ['token', 'access_token', 'bearer_token', 'auth_token'];
      for (final field in tokenFields) {
        if (outerData[field] != null && outerData[field].toString().isNotEmpty) {
          extractedToken = outerData[field].toString();
          print('✅ Token in data["$field"]');
          break;
        }
      }
    }
    
    if (extractedToken == null) {
      print('❌ TOKEN NOT FOUND!');
      print('Available keys: ${json.keys.toList()}');
    } else {
      print('✅ Token: ${extractedToken.substring(0, 20)}...');
    }
    
    // ✅ EXTRACT USER
    UserModel? extractedUser;
    
    if (dataObject != null) {
      if (dataObject['user'] != null && dataObject['user'] is Map) {
        extractedUser = UserModel.fromJson(dataObject['user'] as Map<String, dynamic>);
        print('✅ User in data.user');
      } else if (dataObject['id'] != null) {
        extractedUser = UserModel.fromJson(dataObject);
        print('✅ User in data');
      }
    }
    
    if (extractedUser == null && json['user'] != null && json['user'] is Map) {
      extractedUser = UserModel.fromJson(json['user'] as Map<String, dynamic>);
      print('✅ User at root');
    }
    
    if (extractedUser != null) {
      print('👤 User: ${extractedUser.email} (${extractedUser.role})');
    }
    
    // ✅ EXTRACT MESSAGE
    String? extractedMessage;
    
    if (meta != null && meta['message'] != null) {
      extractedMessage = meta['message'].toString();
    } else if (json['message'] != null) {
      extractedMessage = json['message'].toString();
    } else if (dataObject != null && dataObject['message'] != null) {
      extractedMessage = dataObject['message'].toString();
    }
    extractedMessage ??= 'Login berhasil';
    
    // ✅ EXTRACT SUCCESS
    bool extractedSuccess = true;
    
    if (meta != null && meta['status'] != null) {
      extractedSuccess = meta['status'].toString().toLowerCase() == 'success';
    } else if (json['success'] != null) {
      extractedSuccess = json['success'] as bool;
    }
    
    print('📊 Summary: Success=$extractedSuccess, HasToken=${extractedToken != null}');
    print('🔍 ═══════════════════════════════════════════\n');
    
    return LoginResponse(
      success: extractedSuccess,
      message: extractedMessage,
      token: extractedToken,
      user: extractedUser,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'token': token,
      'user': user?.toJson(),
    };
  }
  
  bool get hasValidToken => token != null && token!.isNotEmpty;
  bool get hasValidUser => user != null;
  bool get isValid => hasValidToken;
}