import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';

class HomeLowonganController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final activeTab = 0.obs; // Index 0 untuk Home page
  
  // Sample data - should be replaced with API call
  final List<JobDetailModel> _jobData = const [
    JobDetailModel(
      companyLogo: 'assets/images/hummasoft.png',
      companyName: 'Hummasoft',
      companyFullName: 'PT. Humma Teknologi Indonesia',
      location: 'Malang, Indonesia',
      jobTitle: 'Magang Divisi UI/UX Design',
      applicantCount: '67 Pelamar',
      duration: '6 Bulan',
    ),
    JobDetailModel(
      companyLogo: 'assets/images/hummasoft.png',
      companyName: 'Hummasoft',
      companyFullName: 'PT. Humma Teknologi Indonesia',
      location: 'Malang, Indonesia',
      jobTitle: 'Magang Divisi Mobile Developer',
      applicantCount: '45 Pelamar',
      duration: '6 Bulan',
    ),
    JobDetailModel(
      companyLogo: 'assets/images/hummasoft.png',
      companyName: 'Hummasoft',
      companyFullName: 'PT. Humma Teknologi Indonesia',
      location: 'Malang, Indonesia',
      jobTitle: 'Magang Divisi Web Developer',
      applicantCount: '32 Pelamar',
      duration: '6 Bulan',
    ),
  ];

  List<JobDetailModel> get jobData => _jobData;

  void handleSearchChanged(String value) {
    // TODO: Implement search logic
    debugPrint('Search: $value');
  }

  void handleTabChange(int index) {
    debugPrint('Tab changed to index: $index');
    
    activeTab.value = index;
    _navigateToTab(index);
  }

  void _navigateToTab(int index) {
    switch (index) {
      case 0:
        // Already on Home page
        debugPrint('Already on Home page');
        break;
        
      case 1:
        // Navigate to Apply page
        debugPrint('Navigating to Apply: ${AppRoutes.APPLIED_JOBS}');
        Get.offAllNamed(AppRoutes.APPLIED_JOBS);
        break;
        
      case 2:
        // Navigate to Lowongan page
        debugPrint('Navigating to Lowongan: ${AppRoutes.LOWONGAN}');
        Get.offAllNamed(AppRoutes.LOWONGAN);
        break;
        
      case 3:
        // Navigate to Profile
        debugPrint('Navigating to Profile: ${AppRoutes.PROFILE}');
        Get.offAllNamed(AppRoutes.PROFILE);
        break;
    }
  }

  // ✅ NEW: Navigate ke Detail Lowongan
  void navigateToJobDetail(JobDetailModel job) {
    debugPrint('Navigating to job detail: ${job.jobTitle}');
    Get.toNamed(
      AppRoutes.DETAIL_LOWONGAN,
      arguments: job,
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}