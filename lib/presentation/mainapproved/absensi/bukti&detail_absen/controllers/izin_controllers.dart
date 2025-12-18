
import 'package:flutter/foundation.dart';

class IzinController extends ChangeNotifier {
  String _description = '';
  String? _imageUrl;

  String get description => _description;
  String? get imageUrl => _imageUrl;

  set description(String value) {
    _description = value;
    notifyListeners();
  }

  set imageUrl(String? value) {
    _imageUrl = value;
    notifyListeners();
  }

  void reset() {
    _description = '';
    _imageUrl = null;
    notifyListeners();
  }
}
