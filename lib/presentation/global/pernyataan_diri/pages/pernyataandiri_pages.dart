import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/core/utils/theme/app_text_styles.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/controllers/pernyataandiri_controllers.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/input%20form_widgets.dart';

class PernyataanDiriPage extends StatefulWidget {
  @override
  State<PernyataanDiriPage> createState() => _PernyataanDiriPageState();
}

class _PernyataanDiriPageState extends State<PernyataanDiriPage> {
  // ✅ Get controller
  final controller = Get.find<PernyataanDiriController>();
  
  // ✅ Get job data from arguments
  JobDetailModel? job;

  @override
  void initState() {
    super.initState();
    // ✅ Ambil data job dari arguments
    job = Get.arguments as JobDetailModel?;
    debugPrint('Pernyataan Diri - Received job: ${job?.jobTitle}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.surface),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Pernyataan Diri',
          style: AppTextStyles.h2.copyWith(color: AppColors.surface),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 HEADER with Job Info
            _buildHeaderPernyataanDiri(),
            // 🔹 ISI FORM
            InputForm(job: job), // ✅ Pass job data ke form
          ],
        ),
      ),
    );
  }

  // ✅ Header dengan informasi job
  Widget _buildHeaderPernyataanDiri() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      color: AppColors.primary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // === LOGO BOX ===
          Container(
            width: 90,
            height: 90,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.35),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(
              job?.companyLogo ?? "assets/images/hummasoft.png",
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.business,
                  size: 40,
                  color: Color(0xFF2563EB),
                );
              },
            ),
          ),

          const SizedBox(height: 5),

          // === TITLE ===
          Text(
            job?.jobTitle ?? 'Product Designer',
            style: AppTextStyles.h2.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 4),

          // === SUBTITLE ===
          Text(
            '${job?.companyName ?? 'Hummasoft'} - ${job?.location ?? 'Malang'} - 1 day ago',
            style: AppTextStyles.body.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}