import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PernyataanDiriController extends GetxController {
  // OBSERVABLES
  Rx<DateTime?> tanggalMulai = Rx<DateTime?>(null);
  Rx<DateTime?> tanggalBerakhir = Rx<DateTime?>(null);
  RxString infoDiri = ''.obs;

  // FORMATTER
  String formatTanggal(DateTime? date) {
    if (date == null) return "Pilih tanggal";
    return DateFormat('dd MMMM yyyy', 'id').format(date);
  }

  // DATE PICKER
  Future<void> pilihTanggal(BuildContext context, bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      if (isStart) {
        tanggalMulai.value = picked;
      } else {
        tanggalBerakhir.value = picked;
      }
    }
  }
}