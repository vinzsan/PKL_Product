import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/tambah_jurnal/controllers/tambah_jurnal_controller.dart';
import 'package:pkl_hummatech/presentation/global/tambah_jurnal/views/jurnal_view.dart';

class FormJurnalPage extends GetView<FormJurnalController> {
  const FormJurnalPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const FormJurnalView();
  }
}