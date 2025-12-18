import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:desktop_drop/desktop_drop.dart';

class UploadArea extends StatefulWidget {
  final Function(String?) onFileChanged;

  const UploadArea({Key? key, required this.onFileChanged}) : super(key: key);

  @override
  _UploadAreaState createState() => _UploadAreaState();
}

class _UploadAreaState extends State<UploadArea> {
  String? filePath;
  bool isDragging = false;

  bool get supportDragDrop {
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      return false;
    }
    return true;
  }

  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
    );

    if (result != null) {
      filePath = result.files.single.path;
      widget.onFileChanged(filePath);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget uploadBox = InkWell(
      onTap: pickFile,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        height: 180, // ✅ LEBIH BESAR
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDragging
              ? Colors.purple.withOpacity(0.05)
              : Colors.grey[50],
          border: Border.all(
            color: isDragging ? Colors.purple : Colors.grey[300]!,
            width: isDragging ? 2 : 1,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ✅ GUNAKAN ICON DARI ASSETS
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                'assets/icon/upload.png',
                width: 32,
                height: 32,
                color: Colors.purple,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback jika icon tidak ada
                  return const Icon(
                    Icons.cloud_upload_outlined,
                    size: 32,
                    color: Colors.purple,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
                children: [
                  const TextSpan(
                    text: 'Click to Upload',
                    style: TextStyle(
                      color: Colors.purple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (supportDragDrop)
                    TextSpan(
                      text: ' or drag and drop',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "(Max. File size: 25 MB)",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
            if (filePath != null && filePath!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green[600], size: 16),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        filePath!.split('/').last,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.green[700],
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (!supportDragDrop) {
      return uploadBox;
    }

    return DropTarget(
      onDragEntered: (_) {
        setState(() => isDragging = true);
      },
      onDragExited: (_) {
        setState(() => isDragging = false);
      },
      onDragDone: (detail) {
        if (detail.files.isNotEmpty) {
          filePath = detail.files.first.path;
          widget.onFileChanged(filePath);
          setState(() {});
        }
      },
      child: uploadBox,
    );
  }
}