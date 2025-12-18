import 'package:get/get.dart';
import 'package:flutter/material.dart';

class DataPribadiController extends GetxController {
  final cvFile = Rx<String?>(null);
  final cvFileName = 'CV_Ahmad_Fauzi.pdf'.obs;

  void navigateToEditData() {
    Get.snackbar(
      'Info',
      'Fitur edit data segera hadir!',
      snackPosition: SnackPosition.TOP,
    );
  }

  void viewCV() {
    Get.snackbar(
      'Info',
      'Fitur view CV segera hadir!',
      snackPosition: SnackPosition.TOP,
    );
  }

  void downloadCV() {
    Get.snackbar(
      '✅ Berhasil',
      'CV berhasil diunduh!',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }
}