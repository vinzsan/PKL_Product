import 'dart:typed_data';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import '../controllers/datadiri_controller.dart';

class UpfotoWidget extends StatelessWidget {
  UpfotoWidget({super.key});
  
  final controller = Get.find<DatadiriController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      dynamic selectedImage = controller.fotoFile.value;
      String? fileName = controller.fotoFileName.value.isEmpty 
          ? null 
          : controller.fotoFileName.value;
      bool isUploaded = controller.isFotoUploaded.value;

      Future<void> pickImage(FormFieldState<dynamic> state) async {
        try {
          print('🎯 Starting file picker for photo...');
          
          FilePickerResult? result = await FilePicker.platform.pickFiles(
            type: FileType.custom,
            allowedExtensions: ['jpg', 'jpeg', 'png'],
            allowMultiple: false,
            withData: kIsWeb,
          );

          if (result != null) {
            final platformFile = result.files.single;
            print('📁 File picked: ${platformFile.name}');
            print('   Size: ${platformFile.size} bytes');
            print('   Extension: ${platformFile.extension}');
            
            // Get file size
            int bytes;
            if (kIsWeb) {
              bytes = platformFile.bytes?.length ?? 0;
            } else {
              bytes = platformFile.size;
            }
            
            final sizeInMb = bytes / (1024 * 1024);
            print('   Size in MB: ${sizeInMb.toStringAsFixed(2)}');

            if (sizeInMb > 25) {
              state.didChange(null);
              controller.fotoFile.value = null;
              controller.fotoFileName.value = '';
              controller.isFotoUploaded.value = false;
              state.validate();
              
              Get.dialog(
                AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  title: const Row(
                    children: [
                      Icon(Icons.error_outline, color: Colors.red, size: 28),
                      SizedBox(width: 12),
                      Text('Error', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  content: const Text(
                    'Tidak dapat mengunggah file terlalu besar',
                    style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('OK', style: TextStyle(color: Color(0xFF0066FF))),
                    ),
                  ],
                ),
              );
            } else {
              // ✅ PENTING: Simpan File object atau bytes
              dynamic fileToSave;
              
              if (kIsWeb) {
                // Web: Simpan bytes
                final fileBytes = platformFile.bytes;
                if (fileBytes != null) {
                  fileToSave = fileBytes;
                  print('✅ Saving as Uint8List (${fileBytes.length} bytes)');
                }
              } else {
                // Mobile: Simpan File object
                final filePath = platformFile.path;
                if (filePath != null) {
                  fileToSave = File(filePath); // ✅ SIMPAN SEBAGAI FILE OBJECT!
                  print('✅ Saving as File object: $filePath');
                }
              }
              
              if (fileToSave != null) {
                controller.onFotoUploaded(fileToSave, platformFile.name);
                state.didChange(fileToSave);
                state.validate();
                print('✅ Photo successfully saved to controller');
              } else {
                throw Exception('Failed to get file data');
              }
            }
          } else {
            print('⚠️ File picker cancelled');
          }
        } catch (e) {
          print('❌ Error picking image: $e');
          Get.dialog(
            AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              title: const Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.red, size: 28),
                  SizedBox(width: 12),
                  Text('Error', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              content: Text(
                'Gagal memilih file: $e',
                style: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
              ),
              actions: [
                TextButton(
                  onPressed: () => Get.back(),
                  child: const Text('OK', style: TextStyle(color: Color(0xFF0066FF))),
                ),
              ],
            ),
          );
        }
      }

      return FormField<dynamic>(
        initialValue: selectedImage,
        validator: (value) {
          if (!controller.isFotoUploaded.value) {
            return "Unggah foto terlebih dahulu! (Max. File size : 25 MB)";
          }
          return null;
        },
        builder: (state) {
          return Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Upload Foto Diri Anda",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C3E50),
                  ),
                ),
                const SizedBox(height: 12),
                
                Stack(
                  children: [
                    GestureDetector(
                      onTap: () => pickImage(state),
                      child: DottedBorder(
                        color: state.hasError
                            ? Colors.red
                            : isUploaded
                                ? const Color(0xFF00C853)
                                : const Color(0xFF4A90E2),
                        strokeWidth: 2,
                        dashPattern: const [8, 4],
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        child: Container(
                          height: 160,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: selectedImage == null
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.upload_file_outlined,
                                        size: 42,
                                        color: Color(0xFF4A90E2),
                                      ),
                                      const SizedBox(height: 10),
                                      const Text(
                                        'Klik untuk mengunggah',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF333333),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        state.hasError && state.errorText != null
                                            ? state.errorText!
                                            : '(Max. File size: 25 MB)',
                                        style: TextStyle(
                                          color: state.hasError
                                              ? Colors.red
                                              : const Color(0xFF4A90E2),
                                          fontSize: 11,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                )
                              : Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: kIsWeb && selectedImage is Uint8List
                                            ? Image.memory(
                                                selectedImage,
                                                width: 90,
                                                height: 90,
                                                fit: BoxFit.cover,
                                              )
                                            : const Icon(
                                                Icons.image,
                                                size: 90,
                                                color: Color(0xFF4A90E2),
                                              ),
                                      ),
                                      const SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                        child: Text(
                                          fileName ?? "Unknown",
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF333333),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Ubah file",
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF4A90E2),
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ),
                    
                    if (isUploaded)
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color(0xFF00C853),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(5),
                          child: const Icon(
                            Icons.check,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    });
  }
}