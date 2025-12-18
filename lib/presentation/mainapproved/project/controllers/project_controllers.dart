import 'package:get/get.dart';

class ProjekController extends GetxController {
  // ===== TAB CONTROLLER =====
  RxInt selectedTabIndex = 0.obs;

  void changeTab(int index) {
    selectedTabIndex.value = index;
  }

  // ===== DATA PROJEK =====
  final List<Map<String, dynamic>> projekList = [
    {
      "title": "Tahap Pengenalan",
      "progress": 100,
      "status": "Selamat! Tahap ini sudah selesai",
    },
    {
      "title": "Tahap Dasar",
      "progress": 70,
      "status": "Selesaikan! Lanjut ke tahap selanjutnya",
    },
    {
      "title": "Tahap Mini Projek",
      "progress": 40,
      "status": "Selesaikan! Lanjut ke tahap selanjutnya",
    },
    {"title": "Tahap Mini Projek 2", "progress": 0, "status": "Belum Dimulai"},
  ];
}