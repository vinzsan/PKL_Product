import 'package:pkl_hummatech/data/models/auth/user_model.dart';

class RegisterResponse {
  final bool? success;
  final String? message;
  final String? token;
  final UserModel? user;

  RegisterResponse({
    this.success,
    this.message,
    this.token,
    this.user,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    print('');
    print('🔍 ═══════════════════════════════════════════');
    print('🔍 REGISTER RESPONSE PARSER - DETAILED DEBUG');
    print('🔍 ═══════════════════════════════════════════');
    print('📦 Full JSON: $json');
    print('📋 Root Keys: ${json.keys.toList()}');
    print('');
    
    // ✅ EXTRACT META
    Map<String, dynamic>? meta;
    if (json['meta'] != null && json['meta'] is Map) {
      meta = json['meta'] as Map<String, dynamic>;
      print('✅ Meta found:');
      print('   Keys: ${meta.keys.toList()}');
      print('   Content: $meta');
    }
    
    // ✅ EXTRACT DATA - Handle nested structure
    Map<String, dynamic>? dataObject;
    
    print('');
    print('🔍 Analyzing data structure...');
    
    if (json['data'] != null && json['data'] is Map) {
      final outerData = json['data'] as Map<String, dynamic>;
      print('✅ Found json["data"]');
      print('   Keys: ${outerData.keys.toList()}');
      
      // Check for nested data.data
      if (outerData['data'] != null && outerData['data'] is Map) {
        dataObject = outerData['data'] as Map<String, dynamic>;
        print('✅ Found NESTED data.data');
        print('   Keys: ${dataObject.keys.toList()}');
      } else {
        dataObject = outerData;
        print('✅ Using single data level');
      }
    }
    
    // ✅ TOKEN EXTRACTION - ULTRA COMPREHENSIVE
    print('');
    print('🔑 ═══════════════════════════════════════════');
    print('🔑 TOKEN EXTRACTION - ALL STRATEGIES');
    print('🔑 ═══════════════════════════════════════════');
    
    String? extractedToken;
    
    // ✅ STRATEGY 1: Check dataObject for all possible token fields
    if (dataObject != null && extractedToken == null) {
      print('📍 Strategy 1: Checking dataObject...');
      print('   Available fields: ${dataObject.keys.toList()}');
      
      final tokenFields = [
        'token', 
        'access_token', 
        'bearer_token', 
        'auth_token',
        'api_token',
        'user_token',
      ];
      
      for (final field in tokenFields) {
        if (dataObject.containsKey(field) && 
            dataObject[field] != null && 
            dataObject[field].toString().isNotEmpty) {
          extractedToken = dataObject[field].toString();
          print('   ✅ Token found: dataObject["$field"]');
          print('   ✅ Value: ${extractedToken.substring(0, 20)}...');
          break;
        }
      }
      
      if (extractedToken == null) {
        print('   ❌ No token in dataObject');
        print('');
        print('   📦 All dataObject fields:');
        dataObject.forEach((key, value) {
          final preview = value.toString().length > 100 
              ? '${value.toString().substring(0, 100)}...' 
              : value.toString();
          print('      $key: ${value.runtimeType} = $preview');
        });
      }
    }
    
    // ✅ STRATEGY 2: Check root level
    if (extractedToken == null) {
      print('');
      print('📍 Strategy 2: Checking root level...');
      
      final tokenFields = [
        'token', 
        'access_token', 
        'bearer_token', 
        'auth_token',
        'api_token',
      ];
      
      for (final field in tokenFields) {
        if (json.containsKey(field) && 
            json[field] != null && 
            json[field].toString().isNotEmpty) {
          extractedToken = json[field].toString();
          print('   ✅ Token found: json["$field"]');
          print('   ✅ Value: ${extractedToken.substring(0, 20)}...');
          break;
        }
      }
      
      if (extractedToken == null) {
        print('   ❌ No token at root');
      }
    }
    
    // ✅ STRATEGY 3: Check meta
    if (extractedToken == null && meta != null) {
      print('');
      print('📍 Strategy 3: Checking meta...');
      
      final tokenFields = ['token', 'access_token', 'bearer_token'];
      
      for (final field in tokenFields) {
        if (meta.containsKey(field) && 
            meta[field] != null && 
            meta[field].toString().isNotEmpty) {
          extractedToken = meta[field].toString();
          print('   ✅ Token found: meta["$field"]');
          print('   ✅ Value: ${extractedToken.substring(0, 20)}...');
          break;
        }
      }
      
      if (extractedToken == null) {
        print('   ❌ No token in meta');
      }
    }
    
    // ✅ STRATEGY 4: Check outer data (not nested)
    if (extractedToken == null && 
        json['data'] != null && 
        json['data'] is Map) {
      print('');
      print('📍 Strategy 4: Checking outer data...');
      
      final outerData = json['data'] as Map<String, dynamic>;
      final tokenFields = ['token', 'access_token', 'bearer_token'];
      
      for (final field in tokenFields) {
        if (outerData.containsKey(field) && 
            outerData[field] != null && 
            outerData[field].toString().isNotEmpty) {
          extractedToken = outerData[field].toString();
          print('   ✅ Token found: data["$field"]');
          print('   ✅ Value: ${extractedToken.substring(0, 20)}...');
          break;
        }
      }
      
      if (extractedToken == null) {
        print('   ❌ No token in outer data');
      }
    }
    
    // ✅ FINAL TOKEN CHECK
    print('');
    print('🔑 ═══════════════════════════════════════════');
    if (extractedToken == null || extractedToken.isEmpty) {
      print('❌ CRITICAL: TOKEN NOT FOUND ANYWHERE!');
      print('');
      print('📊 COMPLETE RESPONSE ANALYSIS:');
      print('─────────────────────────────────────────────');
      print('Root structure:');
      print('  Keys: ${json.keys.toList()}');
      
      if (meta != null) {
        print('');
        print('Meta structure:');
        print('  Keys: ${meta.keys.toList()}');
        meta.forEach((key, value) {
          print('  $key: ${value.runtimeType} = $value');
        });
      }
      
      if (json['data'] != null && json['data'] is Map) {
        final outerData = json['data'] as Map<String, dynamic>;
        print('');
        print('Data (outer) structure:');
        print('  Keys: ${outerData.keys.toList()}');
      }
      
      if (dataObject != null) {
        print('');
        print('Data.data (nested) structure:');
        print('  Keys: ${dataObject.keys.toList()}');
        print('');
        print('All nested fields:');
        dataObject.forEach((key, value) {
          print('  $key: ${value.runtimeType} = $value');
        });
      }
      
      print('');
      print('⚠️ BACKEND ISSUE: Response tidak mengandung token!');
      print('⚠️ Pastikan backend mengirim token di response.');
      print('🔑 ═══════════════════════════════════════════');
    } else {
      print('✅ TOKEN SUCCESSFULLY EXTRACTED!');
      print('✅ Token: ${extractedToken.substring(0, 30)}...');
      print('✅ Length: ${extractedToken.length} chars');
      print('🔑 ═══════════════════════════════════════════');
    }
    print('');
    
    // ✅ EXTRACT USER
    UserModel? extractedUser;
    
    print('👤 ═══════════════════════════════════════════');
    print('👤 USER EXTRACTION');
    print('👤 ═══════════════════════════════════════════');
    
    if (dataObject != null) {
      if (dataObject['user'] != null && dataObject['user'] is Map) {
        extractedUser = UserModel.fromJson(
          dataObject['user'] as Map<String, dynamic>
        );
        print('✅ User in data.user');
      } else if (dataObject['id'] != null) {
        extractedUser = UserModel.fromJson(dataObject);
        print('✅ User in data (direct)');
      }
    }
    
    if (extractedUser == null && 
        json['user'] != null && 
        json['user'] is Map) {
      extractedUser = UserModel.fromJson(
        json['user'] as Map<String, dynamic>
      );
      print('✅ User at root');
    }
    
    if (extractedUser != null) {
      print('👤 Details:');
      print('   ID: ${extractedUser.id}');
      print('   Email: ${extractedUser.email}');
      print('   Role: ${extractedUser.role}');
    } else {
      print('⚠️ User data not found');
    }
    print('👤 ═══════════════════════════════════════════');
    print('');
    
    // ✅ EXTRACT MESSAGE
    String? extractedMessage;
    
    if (meta != null && meta['message'] != null) {
      extractedMessage = meta['message'].toString();
    } else if (json['message'] != null) {
      extractedMessage = json['message'].toString();
    } else if (dataObject != null && dataObject['message'] != null) {
      extractedMessage = dataObject['message'].toString();
    }
    extractedMessage ??= 'Registrasi berhasil';
    
    // ✅ EXTRACT SUCCESS
    bool extractedSuccess = true;
    
    if (meta != null && meta['status'] != null) {
      extractedSuccess = meta['status'].toString().toLowerCase() == 'success';
    } else if (json['success'] != null) {
      extractedSuccess = json['success'] as bool;
    }
    
    print('📊 PARSING SUMMARY:');
    print('   Success: $extractedSuccess');
    print('   Message: $extractedMessage');
    print('   Has Token: ${extractedToken != null}');
    print('   Has User: ${extractedUser != null}');
    print('🔍 ═══════════════════════════════════════════');
    print('');
    
    return RegisterResponse(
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