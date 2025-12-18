import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonbiru.dart';

class JobRecommendationCard extends StatelessWidget {
  final JobDetailModel job; // ✅ UBAH: Terima full job object
  final VoidCallback? onPressed; // ✅ UBAH: Optional callback

  const JobRecommendationCard({
    super.key,
    required this.job,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 283,
      height: 231,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(job.companyLogo, width: 46, height: 46),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.companyName,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                        height: 1.5,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      job.companyFullName,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        height: 1.2,
                        color: Color(0xFF8F9298),
                      ),
                    ),
                    Text(
                      job.location,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: Color(0xFF8F9298),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            job.jobTitle,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              height: 1.5,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                job.applicantCount,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  height: 1.2,
                  color: Color(0xFF8F9298),
                ),
              ),
              const Text(' • ', style: TextStyle(color: Color(0xFF8F9298))),
              Text(
                job.duration,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color(0xFF8F9298),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TombolBiru(
            text: 'Lihat Lowongan',
            onPressed: () {
              // ✅ PERBAIKAN: Gunakan GetX navigation dengan arguments
              Get.toNamed(
                AppRoutes.DETAIL_LOWONGAN,
                arguments: job, // Kirim data job
              );
            },
            width: 140,
            height: 37,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}