import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import '../controllers/datadiri_controller.dart';

class UpcvWidget extends StatelessWidget {
  UpcvWidget({super.key});
  
  final controller = Get.find<DatadiriController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      dynamic selectedFile = controller.cvFile.value;
      String? fileName = controller.cvFileName.value.isEmpty 
          ? null 
          : controller.cvFileName.value;
      bool isUploaded = controller.isCvUploaded.value;

      Future pickFile(FormFieldState state) async {
        try {
          print('🎯 Starting file picker for CV...');
          
          FilePickerResult? result = await FilePicker.platform.pickFiles(
            type: FileType.custom,
            allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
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
              controller.cvFile.value = null;
              controller.cvFileName.value = '';
              controller.isCvUploaded.value = false;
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
                controller.onCvUploaded(fileToSave, platformFile.name);
                state.didChange(fileToSave);
                state.validate();
                print('✅ CV successfully saved to controller');
              } else {
                throw Exception('Failed to get file data');
              }
            }
          } else {
            print('⚠️ File picker cancelled');
          }
        } catch (e) {
          print('❌ Error picking CV: $e');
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

      return FormField(
        initialValue: selectedFile,
        validator: (value) {
          if (!controller.isCvUploaded.value) {
            return "Unggah CV terlebih dahulu! (Max. File size : 25 MB)";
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
                Stack(
                  children: [
                    GestureDetector(
                      onTap: () => pickFile(state),
                      child: DottedBorder(
                        color: state.hasError
                            ? Colors.red
                            : isUploaded
                                ? const Color(0xFF00C853)
                                : const Color(0xFFFF9800),
                        strokeWidth: 2,
                        dashPattern: const [8, 4],
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        child: Container(
                          height: 160,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF3E0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: selectedFile == null
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.upload_file_outlined,
                                        size: 42,
                                        color: Color(0xFFFF9800),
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
                                              : const Color(0xFFFF9800),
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
                                      const Icon(
                                        Icons.insert_drive_file_outlined,
                                        size: 50,
                                        color: Color(0xFFFF9800),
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
                                          maxLines: 2,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Ubah file",
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFFFF9800),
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