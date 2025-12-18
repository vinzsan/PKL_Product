import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class AbsenController extends ChangeNotifier {
  // ===================================
  //    STATE
  // ===================================
  Uint8List? _pickedImageBytes;
  String _description = '';

  Uint8List? get pickedImageBytes => _pickedImageBytes;
  String get description => _description;

  set description(String value) {
    _description = value;
    notifyListeners();
  }

  // ===================================
  //    IMAGE PICKER
  // ===================================
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (picked != null) {
      final bytes = await picked.readAsBytes();

      // Validasi ukuran file max 25 MB
      if (bytes.lengthInBytes > 25 * 1024 * 1024) {
        throw Exception('Ukuran foto tidak boleh lebih dari 25 MB');
      }

      _pickedImageBytes = bytes;
      notifyListeners();
    }
  }

  void clearImage() {
    _pickedImageBytes = null;
    notifyListeners();
  }

  // ===================================
  //    VALIDATION
  // ===================================
  bool isDescriptionValid({int minWords = 1}) {
    if (_description.trim().isEmpty) return false;
    final words = _description.trim().split(RegExp(r'\s+'));
    return words.length >= minWords;
  }

  bool get canSubmit {
    return _pickedImageBytes != null && isDescriptionValid();
  }

  // ===================================
  //    RESET
  // ===================================
  void reset() {
    _pickedImageBytes = null;
    _description = '';
    notifyListeners();
  }
}