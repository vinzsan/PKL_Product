import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class ImageCompressionHelper {
  
  /// ✅ COMPRESS IMAGE FILE (Mobile)
  /// Compress ke max 500KB, quality 70%
  static Future<File?> compressImageFile(File file) async {
    try {
      print('');
      print('🔧 ════════════════════════════════════════');
      print('🔧 COMPRESSING IMAGE FILE');
      print('🔧 ════════════════════════════════════════');
      
      final filePath = file.absolute.path;
      final originalSize = await file.length();
      
      print('📄 Original file: ${filePath.split('/').last}');
      print('📦 Original size: ${(originalSize / 1024).toStringAsFixed(2)} KB');
      
      // ✅ Skip compression if already small
      if (originalSize < 500 * 1024) {
        print('✅ File already small enough, skipping compression');
        print('🔧 ════════════════════════════════════════');
        print('');
        return file;
      }
      
      // ✅ GET TEMP DIRECTORY
      final dir = await getTemporaryDirectory();
      final targetPath = '${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';
      
      // ✅ COMPRESS
      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        filePath,
        targetPath,
        quality: 70,
        minWidth: 1024,
        minHeight: 1024,
      );
      
      if (compressedFile == null) {
        print('❌ Compression failed, using original');
        print('🔧 ════════════════════════════════════════');
        print('');
        return file;
      }
      
      final compressedSize = await compressedFile.length();
      final reduction = ((originalSize - compressedSize) / originalSize * 100);
      
      print('✅ Compressed size: ${(compressedSize / 1024).toStringAsFixed(2)} KB');
      print('✅ Reduction: ${reduction.toStringAsFixed(1)}%');
      print('🔧 ════════════════════════════════════════');
      print('');
      
      return File(compressedFile.path);
      
    } catch (e) {
      print('❌ Compression error: $e');
      print('   Using original file');
      print('🔧 ════════════════════════════════════════');
      print('');
      return file;
    }
  }
  
  /// ✅ COMPRESS IMAGE BYTES (Web)
  /// Compress Uint8List untuk web platform
  static Future<Uint8List?> compressImageBytes(Uint8List bytes) async {
    try {
      print('');
      print('🔧 ════════════════════════════════════════');
      print('🔧 COMPRESSING IMAGE BYTES (WEB)');
      print('🔧 ════════════════════════════════════════');
      
      final originalSize = bytes.length;
      print('📦 Original size: ${(originalSize / 1024).toStringAsFixed(2)} KB');
      
      // ✅ Skip if already small
      if (originalSize < 500 * 1024) {
        print('✅ Already small enough');
        print('🔧 ════════════════════════════════════════');
        print('');
        return bytes;
      }
      
      // ✅ COMPRESS
      final compressedBytes = await FlutterImageCompress.compressWithList(
        bytes,
        quality: 70,
        minWidth: 1024,
        minHeight: 1024,
      );
      
      final compressedSize = compressedBytes.length;
      final reduction = ((originalSize - compressedSize) / originalSize * 100);
      
      print('✅ Compressed size: ${(compressedSize / 1024).toStringAsFixed(2)} KB');
      print('✅ Reduction: ${reduction.toStringAsFixed(1)}%');
      print('🔧 ════════════════════════════════════════');
      print('');
      
      return compressedBytes;
      
    } catch (e) {
      print('❌ Compression error: $e');
      print('   Using original bytes');
      print('🔧 ════════════════════════════════════════');
      print('');
      return bytes;
    }
  }
  
  /// ✅ CHECK FILE SIZE
  static Future<bool> isFileTooLarge(dynamic file, {int maxMB = 5}) async {
    try {
      int sizeInBytes = 0;
      
      if (file is File) {
        sizeInBytes = await file.length();
      } else if (file is Uint8List) {
        sizeInBytes = file.length;
      } else if (file is Map && file['bytes'] is Uint8List) {
        sizeInBytes = (file['bytes'] as Uint8List).length;
      }
      
      final sizeInMB = sizeInBytes / (1024 * 1024);
      print('📦 File size: ${sizeInMB.toStringAsFixed(2)} MB');
      
      return sizeInMB > maxMB;
      
    } catch (e) {
      print('❌ Error checking file size: $e');
      return false;
    }
  }
}