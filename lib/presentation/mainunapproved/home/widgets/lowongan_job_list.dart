import 'package:flutter/material.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/widgets/Daftar_lowongan.dart';

class LowonganJobList extends StatelessWidget {
  final List<JobDetailModel> jobData;
  final VoidCallback onJobPressed;

  const LowonganJobList({
    super.key,
    required this.jobData,
    required this.onJobPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: jobData.length,
      itemBuilder: (_, index) {
        final job = jobData[index];
        return JobListCard(
          companyLogo: job.companyLogo,
          companyName: job.companyName,
          companyFullName: job.companyFullName,
          location: job.location,
          jobTitle: job.jobTitle,
          applicantCount: job.applicantCount,
          duration: job.duration,
          onPressed: onJobPressed,
        );
      },
    );
  }
}