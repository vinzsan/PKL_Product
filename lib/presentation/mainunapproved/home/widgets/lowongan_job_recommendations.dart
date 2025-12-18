import 'package:flutter/material.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';
import 'package:pkl_hummatech/shared/widgets/card/JobRecommendationCard.dart';

class LowonganJobRecommendations extends StatelessWidget {
  final List<JobDetailModel> jobData;
  final VoidCallback? onJobPressed; // ✅ UBAH: Optional

  const LowonganJobRecommendations({
    super.key,
    required this.jobData,
    this.onJobPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 231,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: jobData.length,
        itemBuilder: (_, index) {
          final job = jobData[index];
          return JobRecommendationCard(
            job: job, // ✅ PERBAIKAN: Kirim full job object
            onPressed: onJobPressed,
          );
        },
      ),
    );
  }
}