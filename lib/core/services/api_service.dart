import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/constant/api_constants.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';
import 'package:pkl_hummatech/core/constant/storage_constants.dart';

class ApiService {
  final StorageService _storage = Get.find<StorageService>();
  
  // ═══════════════════════════════════════════
  // HEADERS - ✅ FIXED TOKEN RETRIEVAL
  // ═══════════════════════════════════════════
  
  Future<Map<String, String>> get _headers async {
    final token = _storage.getString(StorageConstants.token);
    
    print('🔑 Getting headers...');
    print('   Token exists: ${token != null && token.isNotEmpty}');
    if (token != null && token.isNotEmpty) {
      print('   Token: ${token.substring(0, 20)}...');
    }
    
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Cache-Control': 'no-cache',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  // ✅ CRITICAL FIX: Separate method for multipart headers
  Future<Map<String, String>> get _headersMultipart async {
    final token = _storage.getString(StorageConstants.token);
    
    print('🔑 Getting multipart headers...');
    print('   Token exists: ${token != null && token.isNotEmpty}');
    if (token != null && token.isNotEmpty) {
      print('   Token: ${token.substring(0, 20)}...');
    } else {
      print('   ❌ WARNING: No token found in storage!');
    }
    
    return {
      'Accept': 'application/json',
      'Cache-Control': 'no-cache',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }
  
  // ═══════════════════════════════════════════
  // GET REQUEST
  // ═══════════════════════════════════════════
  
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      var url = Uri.parse(ApiConstants.getFullUrl(endpoint));
      
      if (queryParameters != null && queryParameters.isNotEmpty) {
        final stringParams = queryParameters.map(
          (key, value) => MapEntry(key, value.toString()),
        );
        url = url.replace(queryParameters: stringParams);
      }
      
      final headers = await _headers;
      
      print('🌐 GET: $url');
      print('📦 Headers: $headers');
      
      final response = await http.get(url, headers: headers)
          .timeout(ApiConstants.connectionTimeout);
      
      return _handleResponse(response);
    } on SocketException {
      throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format response tidak valid.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan: $e');
    }
  }
  
  // ═══════════════════════════════════════════
  // POST REQUEST (JSON)
  // ═══════════════════════════════════════════
  
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(endpoint));
      final headers = await _headers;
      
      print('');
      print('🌐 ============================================');
      print('🌐 API POST REQUEST');
      print('🌐 ============================================');
      print('📍 Endpoint: $endpoint');
      print('🔗 Full URL: $url');
      print('📦 Headers:');
      headers.forEach((key, value) {
        if (key.toLowerCase() == 'authorization') {
          print('   $key: Bearer ${value.replaceAll('Bearer ', '').substring(0, 20)}...');
        } else {
          print('   $key: $value');
        }
      });
      print('📤 Request Body: ${jsonEncode(data)}');
      print('🌐 ============================================');
      print('');
      
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(data),
      ).timeout(
        ApiConstants.connectionTimeout,
        onTimeout: () {
          throw Exception('Request timeout - Server tidak merespon dalam ${ApiConstants.connectionTimeout.inSeconds} detik');
        },
      );
      
      print('');
      print('📥 ============================================');
      print('📥 API RESPONSE RECEIVED');
      print('📥 ============================================');
      print('📊 Status Code: ${response.statusCode}');
      print('📊 Status Message: ${response.reasonPhrase}');
      print('📏 Response Length: ${response.body.length} bytes');
      print('📦 Response Body Preview (first 500 chars):');
      print(response.body.length > 500 
          ? '${response.body.substring(0, 500)}...' 
          : response.body);
      print('📥 ============================================');
      print('');
      
      return _handleResponse(response);
      
    } on SocketException catch (e) {
      print('❌ SocketException: $e');
      throw Exception('Tidak dapat terhubung ke server.\n\nPeriksa:\n• Koneksi internet\n• URL server: ${ApiConstants.baseUrl}');
    } on TimeoutException catch (e) {
      print('❌ TimeoutException: $e');
      throw Exception('Request timeout.\n\nServer tidak merespon.');
    } on HttpException catch (e) {
      print('❌ HttpException: $e');
      throw Exception('HTTP Error: $e');
    } on FormatException catch (e) {
      print('❌ FormatException: $e');
      throw Exception('Response format invalid: $e');
    } catch (e) {
      print('❌ Unknown Error: $e');
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  // ═══════════════════════════════════════════
  // POST MULTIPART - ✅ COMPLETELY REWRITTEN
  // ═══════════════════════════════════════════
  
  Future<Map<String, dynamic>> postMultipart(
    String endpoint, {
    Map<String, dynamic>? fields,
    Map<String, dynamic>? files,
  }) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(endpoint));
      
      print('');
      print('🌐 ╔═══════════════════════════════════════╗');
      print('🌐 POST MULTIPART REQUEST');
      print('🌐 ╚═══════════════════════════════════════╝');
      print('📍 Endpoint: $endpoint');
      print('🔗 Full URL: $url');
      print('');
      
      // ✅ GET TOKEN EXPLICITLY
      final token = _storage.getString(StorageConstants.token);
      
      print('🔍 TOKEN VERIFICATION:');
      if (token == null || token.isEmpty) {
        print('   ❌ CRITICAL: No token found in storage!');
        print('   ❌ This will cause 401 Unauthorized!');
        print('   Storage key used: ${StorageConstants.token}');
        
        // List all storage keys for debugging
        print('');
        print('🔍 Checking all auth-related storage keys:');
        print('   auth_token: ${_storage.getString('auth_token')}');
        print('   temp_register_email: ${_storage.getString('temp_register_email')}');
        print('   temp_user_id: ${_storage.getString('temp_user_id')}');
        print('');
        
        throw Exception('Token tidak ditemukan!\n\nSilakan login atau daftar ulang.');
      }
      
      print('   ✅ Token found: ${token.substring(0, 20)}...');
      print('   Length: ${token.length} characters');
      print('');
      
      // ✅ BUILD HEADERS WITH TOKEN
      final headers = <String, String>{
        'Accept': 'application/json',
        'Cache-Control': 'no-cache',
        'Authorization': 'Bearer $token', // ✅ EXPLICIT TOKEN
      };
      
      print('📦 REQUEST HEADERS:');
      headers.forEach((key, value) {
        if (key.toLowerCase() == 'authorization') {
          print('   $key: Bearer ${value.replaceAll('Bearer ', '').substring(0, 20)}...');
        } else {
          print('   $key: $value');
        }
      });
      print('');
      
      // ✅ CREATE REQUEST
      final request = http.MultipartRequest('POST', url);
      request.headers.addAll(headers);
      
      // ✅ ADD FIELDS
      if (fields != null && fields.isNotEmpty) {
        print('📝 TEXT FIELDS:');
        fields.forEach((key, value) {
          request.fields[key] = value.toString();
          print('   $key: ${value.toString().length > 50 ? '${value.toString().substring(0, 50)}...' : value}');
        });
        print('');
      }
      
      // ✅ ADD FILES
      if (files != null && files.isNotEmpty) {
        print('📎 FILES:');
        
        for (var entry in files.entries) {
          final key = entry.key;
          final value = entry.value;
          
          if (value is File) {
            // Mobile: File object
            final fileBytes = await value.readAsBytes();
            final filename = value.path.split('/').last;
            
            final file = http.MultipartFile.fromBytes(
              key,
              fileBytes,
              filename: filename,
            );
            
            request.files.add(file);
            print('   ✅ $key: $filename (${fileBytes.length} bytes) [File]');
            
          } else if (value is Map && value['bytes'] is Uint8List) {
            // Web: Uint8List
            final bytes = value['bytes'] as Uint8List;
            final filename = value['filename'] as String;
            
            final file = http.MultipartFile.fromBytes(
              key,
              bytes,
              filename: filename,
            );
            
            request.files.add(file);
            print('   ✅ $key: $filename (${bytes.length} bytes) [Uint8List]');
            
          } else {
            print('   ⚠️ $key: Unknown file type (${value.runtimeType})');
          }
        }
        print('');
      }
      
      print('🚀 Sending multipart request...');
      print('🌐 ╚═══════════════════════════════════════╝');
      print('');
      
      // ✅ SEND REQUEST
      final streamedResponse = await request.send()
          .timeout(
            ApiConstants.connectionTimeout,
            onTimeout: () {
              throw Exception('Request timeout - Server tidak merespon');
            },
          );
      
      final response = await http.Response.fromStream(streamedResponse);
      
      print('');
      print('📥 ╔═══════════════════════════════════════╗');
      print('📥 MULTIPART RESPONSE RECEIVED');
      print('📥 ╚═══════════════════════════════════════╝');
      print('📊 Status Code: ${response.statusCode}');
      print('📊 Status Message: ${response.reasonPhrase}');
      print('📏 Response Length: ${response.body.length} bytes');
      print('📦 Response Body Preview:');
      print(response.body.length > 500 
          ? '${response.body.substring(0, 500)}...' 
          : response.body);
      print('📥 ╚═══════════════════════════════════════╝');
      print('');
      
      return _handleResponse(response);
      
    } on SocketException catch (e) {
      print('❌ SocketException: $e');
      throw Exception('Tidak dapat terhubung ke server.\nPeriksa koneksi internet Anda.');
    } on TimeoutException catch (e) {
      print('❌ TimeoutException: $e');
      throw Exception('Request timeout.\nServer tidak merespon.');
    } on HttpException catch (e) {
      print('❌ HttpException: $e');
      throw Exception('HTTP Error: $e');
    } on FormatException catch (e) {
      print('❌ FormatException: $e');
      throw Exception('Format response tidak valid: $e');
    } catch (e) {
      print('❌ Error in postMultipart: $e');
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan: $e');
    }
  }
  
  // ═══════════════════════════════════════════
  // PUT REQUEST
  // ═══════════════════════════════════════════
  
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(endpoint));
      final headers = await _headers;
      
      print('🌐 PUT: $url');
      print('📦 Data: ${jsonEncode(data)}');
      
      final response = await http.put(
        url,
        headers: headers,
        body: jsonEncode(data),
      ).timeout(ApiConstants.connectionTimeout);
      
      return _handleResponse(response);
    } on SocketException {
      throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format response tidak valid.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  // ═══════════════════════════════════════════
  // PUT MULTIPART
  // ═══════════════════════════════════════════
  
  Future<Map<String, dynamic>> putMultipart(
    String endpoint, {
    Map<String, dynamic>? fields,
    Map<String, dynamic>? files,
  }) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(endpoint));
      final headers = await _headersMultipart;
      
      print('🌐 PUT MULTIPART: $url');
      
      final request = http.MultipartRequest('PUT', url);
      request.headers.addAll(headers);
      
      if (fields != null) {
        fields.forEach((key, value) {
          request.fields[key] = value.toString();
        });
      }
      
      if (files != null) {
        for (var entry in files.entries) {
          final key = entry.key;
          final value = entry.value;
          
          if (value is File) {
            final file = await http.MultipartFile.fromPath(
              key,
              value.path,
              filename: value.path.split('/').last,
            );
            request.files.add(file);
          } else if (value is Map && value['bytes'] is Uint8List) {
            final bytes = value['bytes'] as Uint8List;
            final filename = value['filename'] as String;
            
            final file = http.MultipartFile.fromBytes(
              key,
              bytes,
              filename: filename,
            );
            request.files.add(file);
          }
        }
      }
      
      final streamedResponse = await request.send()
          .timeout(ApiConstants.connectionTimeout);
      
      final response = await http.Response.fromStream(streamedResponse);
      
      return _handleResponse(response);
      
    } on SocketException {
      throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format response tidak valid.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan: $e');
    }
  }
  
  // ═══════════════════════════════════════════
  // DELETE REQUEST
  // ═══════════════════════════════════════════
  
  Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(endpoint));
      final headers = await _headers;
      
      print('🌐 DELETE: $url');
      
      final response = await http.delete(url, headers: headers)
          .timeout(ApiConstants.connectionTimeout);
      
      return _handleResponse(response);
    } on SocketException {
      throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format response tidak valid.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan: $e');
    }
  }
  
  // ═══════════════════════════════════════════
  // RESPONSE HANDLER - ✅ IMPROVED 401 HANDLING
  // ═══════════════════════════════════════════
  
  Map<String, dynamic> _handleResponse(http.Response response) {
    print('📥 Status: ${response.statusCode}');
    print('📥 Response: ${response.body}');
    
    try {
      final Map<String, dynamic> data = jsonDecode(response.body);
      
      // ✅ SUCCESS (200-299)
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return data;
      }
      
      // ✅ 401 UNAUTHORIZED - IMPROVED ERROR MESSAGE
      if (response.statusCode == 401) {
        print('');
        print('❌ ╔═══════════════════════════════════════╗');
        print('❌ 401 UNAUTHORIZED ERROR');
        print('❌ ╚═══════════════════════════════════════╝');
        
        // Check if token exists in storage
        final token = _storage.getString(StorageConstants.token);
        if (token == null || token.isEmpty) {
          print('   Reason: No token in storage');
          throw Exception('Token tidak ditemukan.\n\nSilakan login atau daftar ulang.');
        } else {
          print('   Token exists: ${token.substring(0, 20)}...');
          print('   Reason: Token invalid or expired');
        }
        
        final message = data['message'] ?? 
                      (data['meta'] != null && data['meta']['message'] != null
                          ? data['meta']['message']
                          : 'Session tidak valid.');
        
        print('   API Message: $message');
        print('❌ ╚═══════════════════════════════════════╝');
        print('');
        
        throw Exception(message);
      }
      
      // ✅ 404 NOT FOUND
      if (response.statusCode == 404) {
        final message = data['message'] ?? 'Data tidak ditemukan.';
        throw Exception(message);
      }
      
      // ✅ 422 VALIDATION ERROR
      if (response.statusCode == 422) {
        print('🔍 Processing 422 Validation Error');
        
        if (data['meta'] != null && data['meta'] is Map) {
          final meta = data['meta'] as Map<String, dynamic>;
          if (meta['message'] != null) {
            throw Exception(meta['message'].toString());
          }
        }
        
        if (data['errors'] != null) {
          final errors = data['errors'] as Map<String, dynamic>;
          if (errors.isNotEmpty) {
            final firstKey = errors.keys.first;
            final firstError = errors[firstKey];
            
            if (firstError is List && firstError.isNotEmpty) {
              throw Exception(firstError.first.toString());
            } else if (firstError is String) {
              throw Exception(firstError);
            }
          }
        }
        
        if (data['message'] != null) {
          throw Exception(data['message'].toString());
        }
        
        throw Exception('Data yang Anda masukkan tidak valid.');
      }
      
      // ✅ 500 SERVER ERROR
      if (response.statusCode >= 500) {
        final message = data['message'] ?? 
                      (data['meta'] != null && data['meta']['message'] != null
                          ? data['meta']['message']
                          : 'Server sedang bermasalah. Silakan coba lagi nanti.');
        throw Exception(message);
      }
      
      // ✅ OTHER CLIENT ERRORS (400-499)
      if (response.statusCode >= 400 && response.statusCode < 500) {
        final message = data['message'] ?? 
                      (data['meta'] != null && data['meta']['message'] != null
                          ? data['meta']['message']
                          : 'Terjadi kesalahan.');
        throw Exception(message);
      }
      
      throw Exception('Terjadi kesalahan tidak diketahui.');
      
    } on FormatException {
      throw Exception('Format response tidak valid.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  // ═══════════════════════════════════════════
// CHECK PROFILE COMPLETION STATUS
// ═══════════════════════════════════════════

Future<Map<String, dynamic>> checkProfileCompletion() async {
  try {
    print('🔍 Checking profile completion status...');
    
    final response = await get(ApiConstants.isCompleteProfile);
    
    print('✅ Profile status checked');
    print('   Response: $response');
    
    return response;
  } catch (e) {
    print('❌ Check profile completion error: $e');
    rethrow;
  }
}
}