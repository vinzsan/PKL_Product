import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';

class LowonganControllers extends GetxController {
  // Observable variables
  final notificationCount = 3.obs;
  final activeTab = 2.obs; // Index 2 untuk Lowongan page
  final isLoading = false.obs;

  // Search controller
  final searchController = TextEditingController();

  // Jobs list - Sample data menggunakan JobModel yang benar
  final RxList<JobDetailModel> allJobs = <JobDetailModel>[
    const JobDetailModel(
      companyLogo: 'assets/images/hummasoft.png',
      companyName: 'Hummasoft',
      companyFullName: 'PT. Humma Teknologi Indonesia',
      location: 'Malang, Indonesia',
      jobTitle: 'Magang Divisi UI/UX Design',
      applicantCount: '67 Pelamar',
      duration: '6 Bulan',
    ),
    const JobDetailModel(
      companyLogo: 'assets/images/hummasoft.png',
      companyName: 'Hummasoft',
      companyFullName: 'PT. Humma Teknologi Indonesia',
      location: 'Malang, Indonesia',
      jobTitle: 'Magang Divisi Mobile Developer',
      applicantCount: '45 Pelamar',
      duration: '6 Bulan',
    ),
    const JobDetailModel(
      companyLogo: 'assets/images/hummasoft.png',
      companyName: 'Hummasoft',
      companyFullName: 'PT. Humma Teknologi Indonesia',
      location: 'Malang, Indonesia',
      jobTitle: 'Magang Divisi Web Developer',
      applicantCount: '32 Pelamar',
      duration: '6 Bulan',
    ),
    const JobDetailModel(
      companyLogo: 'assets/images/hummasoft.png',
      companyName: 'Hummasoft',
      companyFullName: 'PT. Humma Teknologi Indonesia',
      location: 'Malang, Indonesia',
      jobTitle: 'Magang Divisi Backend Developer',
      applicantCount: '28 Pelamar',
      duration: '6 Bulan',
    ),
  ].obs;

  final RxList<JobDetailModel> filteredJobs = <JobDetailModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // Private Methods
  void _initializeController() {
    filteredJobs.value = allJobs;
    _setupSearchListener();
  }

  void _setupSearchListener() {
    searchController.addListener(() {
      filterJobs(searchController.text);
    });
  }

  // Public Methods
  void filterJobs(String query) {
    if (query.isEmpty) {
      filteredJobs.value = allJobs;
      return;
    }

    filteredJobs.value = allJobs.where((job) {
      return _matchesSearchQuery(job, query);
    }).toList();
  }

  bool _matchesSearchQuery(JobDetailModel job, String query) {
    final lowerQuery = query.toLowerCase();
    final titleMatch = job.jobTitle.toLowerCase().contains(lowerQuery);
    final companyMatch = job.companyName.toLowerCase().contains(lowerQuery);
    final locationMatch = job.location.toLowerCase().contains(lowerQuery);
    return titleMatch || companyMatch || locationMatch;
  }

  Future<void> refreshJobs() async {
    isLoading.value = true;
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    filteredJobs.value = allJobs;
    isLoading.value = false;
  }

  // Navigation Handlers
  void handleBack() {
    Get.back();
  }
  
  void handleNotification() {
    Get.toNamed(AppRoutes.NOTIFICATION);
  }
  
  void handleFilter() {
    Get.toNamed(AppRoutes.FILTER);
  }
  
  // ✅ UPDATE: Navigate ke Detail Lowongan dengan arguments
  void handleJobClick(JobDetailModel job) {
    Get.toNamed(
      AppRoutes.DETAIL_LOWONGAN,
      arguments: job,
    );
  }

  // UI Helpers
  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red[400],
      colorText: Colors.white,
    );
  }
}