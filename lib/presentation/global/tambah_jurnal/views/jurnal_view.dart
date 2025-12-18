import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/tambah_jurnal/controllers/tambah_jurnal_controller.dart';
import 'package:pkl_hummatech/presentation/global/tambah_jurnal/widgets/description_textfield_widgets.dart';
import 'package:pkl_hummatech/presentation/global/tambah_jurnal/widgets/upload_Area_widgets.dart';

class FormJurnalView extends GetView<FormJurnalController> {
  const FormJurnalView({Key? key}) : super(key: key);

  // ============================
  // POPUP KONFIRMASI SIMPAN
  // ============================
  void _showSaveDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.symmetric(horizontal: 40),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  controller.isEditMode.value
                      ? "Yakin anda ingin menyimpan?"
                      : "Yakin anda ingin menyimpan?",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    // Tombol Batal
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6B6B),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Batal",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Tombol Simpan
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            controller.saveJurnal();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF004BFF),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Simpan",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // =========================  UI  ===========================
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Obx(() => Text(
              controller.isEditMode.value ? 'Edit Jurnal' : 'Buat Jurnal',
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            )),
        centerTitle: true,
        // ✅ TIDAK ADA ICON NOTIFIKASI
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =============== HEADER TITLE ==================
            Obx(() => Text(
                  controller.isEditMode.value
                      ? 'Edit Title & Description'
                      : 'Add Title & Description',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                )),
            const SizedBox(height: 24),

            // =============== INPUT JUDUL ==================
            const Text(
              'Masukkan Judul',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),

            Obx(() => TextFormField(
                  controller:
                      TextEditingController(text: controller.judul.value),
                  onChanged: controller.updateJudul,
                  decoration: InputDecoration(
                    hintText: 'Masukkan Judul Disini',
                    hintStyle: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF004BFF)),
                    ),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                )),

            const SizedBox(height: 20),

            // =============== UPLOAD AREA ==================
            UploadArea(onFileChanged: controller.updateFilePath),

            const SizedBox(height: 24),

            // =============== DESKRIPSI ==================
            const Text(
              'Deskripsi Kegiatan',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),

            Obx(() => DescriptionTextField(
                  onChanged: controller.updateDeskripsi,
                  currentLength: controller.deskripsi.value.length,
                  initialText: controller.deskripsi.value,
                )),

            const SizedBox(height: 32),

            // ==================================================
            //                BUTTON SECTION
            // ==================================================
            Obx(() => Column(
              children: [
                // Tombol SIMPAN atau EDIT (tergantung mode)
                Center(
                  child: SizedBox(
                    width: 280,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () => _showSaveDialog(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(205, 223, 254, 1),
                        foregroundColor: const Color.fromRGBO(19, 1, 96, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        controller.isEditMode.value ? 'EDIT' : 'SIMPAN',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Tombol BACK TO JURNAL
                Center(
                  child: SizedBox(
                    width: 280,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF004BFF),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'BACK TO JURNAL',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}