import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InformationFieldController extends GetxController {
  final TextEditingController infoController = TextEditingController();
  
  RxBool isValid = false.obs;
  RxInt textLength = 0.obs;

  void onTextChanged(String text) {
    textLength.value = text.length;
    isValid.value = text.trim().split(' ').where((word) => word.isNotEmpty).length >= 150;
  }

  @override
  void onClose() {
    infoController.dispose();
    super.onClose();
  }
}