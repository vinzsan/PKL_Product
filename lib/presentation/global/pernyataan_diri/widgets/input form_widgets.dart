import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/core/utils/theme/app_text_styles.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/datefield_widgets.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/download_button_widgets.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/infromasi_widgets.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/upload_section_widgets.dart';

class InputForm extends StatefulWidget {
  final JobDetailModel? job; // ✅ Terima job data

  const InputForm({
    super.key,
    this.job,
  });

  @override
  State<InputForm> createState() => _InputFormState();
}

class _InputFormState extends State<InputForm> {
  DateTime? _tanggalMulaiMagang;
  DateTime? _tanggalBerakhirMagang;
  String? _infoDiri;
  bool _isFileUploaded = false; // ✅ Track file upload status

  // ✅ Validasi form sebelum submit
  bool _isFormValid() {
    return _tanggalMulaiMagang != null &&
           _tanggalBerakhirMagang != null &&
           _isFileUploaded &&
           _infoDiri != null &&
           _infoDiri!.isNotEmpty;
  }

  // ✅ Handle upload button
  void _handleUpload() {
    if (!_isFormValid()) {
      Get.snackbar(
        'Form Tidak Lengkap',
        'Mohon lengkapi semua field yang diperlukan',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[100],
        colorText: Colors.red[900],
        icon: const Icon(Icons.error_outline, color: Colors.red),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    // ✅ Show loading
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(
          color: Colors.white,
        ),
      ),
      barrierDismissible: false,
    );

    // ✅ Simulate upload process
    Future.delayed(const Duration(seconds: 2), () {
      Get.back(); // Close loading
      
      // ✅ Navigate ke halaman success dengan membawa data job
      Get.offNamed(
        AppRoutes.APPLY_SUCCESS,
        arguments: widget.job,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PERIODE MAGANG
          Text(
            'Periode Magang',
            style: AppTextStyles.h2.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // FIELD TANGGAL MULAI
          DateFieldWidget(
            label: 'Tanggal Mulai Magang',
            value: _tanggalMulaiMagang,
            enabled: true,
            onTap: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                setState(() {
                  _tanggalMulaiMagang = picked;
                  _tanggalBerakhirMagang = null; // reset agar valid
                });
              }
            },
          ),
          const SizedBox(height: 16),

          // FIELD TANGGAL BERAKHIR
          DateFieldWidget(
            label: 'Tanggal Berakhir Magang',
            value: _tanggalBerakhirMagang,
            enabled: _tanggalMulaiMagang != null,
            onTap: () async {
              if (_tanggalMulaiMagang == null) return;

              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: _tanggalMulaiMagang!,
                firstDate: _tanggalMulaiMagang!,
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                setState(() {
                  _tanggalBerakhirMagang = picked;
                });
              }
            },
          ),
          const SizedBox(height: 16),

          // DOWNLOAD PDF SECTION
          DownloadPdfWidget(
            canDownload:
                _tanggalMulaiMagang != null && _tanggalBerakhirMagang != null,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Downloading PDF...')),
              );
            },
          ),

          const SizedBox(height: 24),

          // UPLOAD DATA DIRI
          Text(
            'Upload Data Diri',
            style: AppTextStyles.h2.copyWith(
              color: const Color.fromARGB(255, 24, 24, 24),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          Text(
            'Add your PDF file to apply for a job',
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 16),

          // UPLOAD SECTION
          UploadSectionWidget(
            onTap: () {
              // ✅ Simulate file upload
              setState(() {
                _isFileUploaded = true;
              });
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('File berhasil dipilih'),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),

          // ✅ Show file status if uploaded
          if (_isFileUploaded)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'File telah dipilih',
                    style: TextStyle(
                      color: Colors.green[700],
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 24),

          // INFORMATION SECTION
          InformationFieldWidget(
            onChanged: (value) {
              setState(() {
                _infoDiri = value;
              });
            },
          ),

          const SizedBox(height: 32),

          // ✅ UPLOAD BUTTON dengan validasi
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: _handleUpload, // ✅ Call handler
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isFormValid() 
                      ? AppColors.primary 
                      : Colors.grey[400], // ✅ Disabled style
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'UPLOAD',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}