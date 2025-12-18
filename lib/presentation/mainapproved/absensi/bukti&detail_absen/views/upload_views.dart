
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';

class UploadView extends StatelessWidget {
  final Uint8List? imageBytes;
  final VoidCallback? onClear;
  final VoidCallback? onTap;

  const UploadView({
    super.key,
    this.imageBytes,
    this.onClear,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (imageBytes != null) {
      return _buildImagePreview();
    }
    return _buildUploadPlaceholder();
  }

  Widget _buildImagePreview() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Image.memory(
            imageBytes!,
            width: double.infinity,
            height: 180,
            fit: BoxFit.cover,
          ),
          if (onClear != null)
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: onClear,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildUploadPlaceholder() {
    return DottedBorder(
      borderType: BorderType.RRect,
      dashPattern: const [8, 6],
      color: Colors.grey.shade400,
      radius: const Radius.circular(12),
      strokeWidth: 1.6,
      child: Container(
        width: double.infinity,
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(10),
                child: Icon(
                  Icons.upload_file,
                  color: Colors.purple,
                  size: 28,
                ),
              ),
              const SizedBox(height: 12),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Click to Upload',
                      style: TextStyle(
                        color: Colors.purple.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const TextSpan(
                      text: ' or drag and drop',
                      style: TextStyle(color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                '(Max. File size: 25 MB)',
                style: TextStyle(color: Colors.black45),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
