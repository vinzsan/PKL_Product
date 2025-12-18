import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/pages/applied_jobs_page.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonbiru.dart';

class JobListCard extends StatelessWidget {
  final String companyLogo;
  final String companyName;
  final String companyFullName;
  final String location;
  final String jobTitle;
  final String applicantCount;
  final String duration;
  final VoidCallback onPressed;

  const JobListCard({
    super.key,
    required this.companyLogo,
    required this.companyName,
    required this.companyFullName,
    required this.location,
    required this.jobTitle,
    required this.applicantCount,
    required this.duration,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 347,
      height: 165,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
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
              Image.asset(companyLogo, width: 46, height: 46),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    companyName,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    companyFullName,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xFF8F9298),
                    ),
                  ),
                  Text(
                    location,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xFF8F9298),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            jobTitle,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                applicantCount,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color(0xFF8F9298),
                ),
              ),
              const Text(' • ', style: TextStyle(color: Color(0xFF8F9298))),
              Text(
                duration,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color(0xFF8F9298),
                ),
              ),
              const Spacer(),
              TombolBiru(
                text: 'Lihat Lowongan',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AppliedJobsPage(),
                    ),
                  );
                },
                width: 118,
                height: 35,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
