import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/succes_content_widgets.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/succes_header_widgets.dart';

class JobApplicationSuccessPage extends StatelessWidget {
  const JobApplicationSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Get job data from arguments
    final JobDetailModel? job = Get.arguments as JobDetailModel?;
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SuccessHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: SuccessContent(job: job), // ✅ Pass job data
            ),
          ),
        ],
      ),
    );
  }
}