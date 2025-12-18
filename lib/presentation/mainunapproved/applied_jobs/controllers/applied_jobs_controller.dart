import 'package:get/get.dart';
import 'package:pkl_hummatech/core/services/api_service.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/data/models/applied_jobs/applied_job_model.dart';
import 'package:pkl_hummatech/data/models/detail_jobs/job_detail_model.dart';

class AppliedJobsController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  
  // Observable variables
  final selectedFilter = 'All'.obs;
  final isLoading = false.obs;
  final RxList<AppliedJobModel> allJobs = <AppliedJobModel>[].obs;
  final RxList<AppliedJobModel> filteredJobs = <AppliedJobModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadJobs();
  }

  // ==================== DATA LOADING ====================
  
  Future<void> loadJobs() async {
    try {
      isLoading.value = true;
      
      await Future.delayed(const Duration(milliseconds: 800));
      allJobs.value = _getDummyJobs();
      
      applyFilter();
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal memuat data lamaran: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshJobs() async {
    await loadJobs();
  }

  // ==================== FILTERING ====================
  
  void setFilter(String filter) {
    selectedFilter.value = filter;
    applyFilter();
  }

  void applyFilter() {
    if (selectedFilter.value == 'All') {
      filteredJobs.value = allJobs;
    } else if (selectedFilter.value == 'Accepted') {
      filteredJobs.value = allJobs
          .where((job) => 
              job.status == 'Approved' || 
              job.status == 'Interview')
          .toList();
    } else if (selectedFilter.value == 'Applied') {
      filteredJobs.value = allJobs
          .where((job) => 
              job.status == 'Applied' || 
              job.status == 'Under Review')
          .toList();
    } else {
      filteredJobs.value = allJobs
          .where((job) => job.status == selectedFilter.value)
          .toList();
    }
  }

  // ==================== COUNTS ====================
  
  int get allCount => allJobs.length;
  
  int get appliedCount => allJobs
      .where((job) => job.status == 'Applied' || job.status == 'Under Review')
      .length;
  
  int get acceptedCount => allJobs
      .where((job) => job.status == 'Approved' || job.status == 'Interview')
      .length;
  
  int get rejectedCount => allJobs
      .where((job) => job.status == 'Rejected')
      .length;

  // ==================== NAVIGATION ====================
  
  void navigateToDetail(AppliedJobModel job) {
    // ✅ CONVERT AppliedJobModel ke JobDetailModel untuk navigasi
    final jobDetail = JobDetailModel(
      companyLogo: job.companyLogo,
      companyName: job.companyName,
      companyFullName: job.companyFullName,
      location: job.location,
      jobTitle: job.jobTitle,
      applicantCount: job.applicantCount,
      duration: job.duration,
    );
    
    // ✅ NAVIGATE ke Detail Lowongan dengan arguments
    Get.toNamed(
      AppRoutes.DETAIL_LOWONGAN,
      arguments: jobDetail,
    );
  }

  // ==================== DUMMY DATA ====================
  
  List<AppliedJobModel> _getDummyJobs() {
    return [
      AppliedJobModel(
        id: '1',
        jobId: 'job_001',
        companyLogo: 'assets/logo/google.jpeg',
        companyName: 'Google',
        companyFullName: 'Google LLC',
        location: 'Mountain View, CA',
        jobTitle: 'Sr. UI UX Designer',
        applicantCount: '150 Pelamar',
        duration: '6 Bulan',
        status: 'Approved',
        appliedDate: '2 days ago',
        appliedAt: DateTime.now().subtract(const Duration(days: 2)),
        description: 'We can be mighty. Explore a curated list of companies with less than 150 employees, updated every week.',
        experience: '4-5 years exp.',
        workType: 'Remote',
        salary: '\$10k/month',
      ),
      AppliedJobModel(
        id: '2',
        jobId: 'job_002',
        companyLogo: 'assets/logo/dribble.png',
        companyName: 'Dribble',
        companyFullName: 'Dribble Inc.',
        location: 'San Francisco, CA',
        jobTitle: 'Product Manager',
        applicantCount: '89 Pelamar',
        duration: '6 Bulan',
        status: 'Applied',
        appliedDate: '5 days ago',
        appliedAt: DateTime.now().subtract(const Duration(days: 5)),
        description: 'We can be mighty. Explore a curated list of companies with less than 150 employees, updated every week.',
        experience: '2-3 years exp.',
        workType: 'Remote',
        salary: '\$10k/month',
      ),
      AppliedJobModel(
        id: '3',
        jobId: 'job_003',
        companyLogo: 'assets/logo/youtube.png',
        companyName: 'YouTube',
        companyFullName: 'YouTube LLC',
        location: 'Los Angeles, CA',
        jobTitle: 'Graphic Designer',
        applicantCount: '120 Pelamar',
        duration: '6 Bulan',
        status: 'Rejected',
        appliedDate: '1 week ago',
        appliedAt: DateTime.now().subtract(const Duration(days: 7)),
        description: 'We can be mighty. Explore a curated list of companies with less than 150 employees, updated every week.',
        experience: '0-2 years exp.',
        workType: 'On-site',
        salary: '\$5k/month',
      ),
      AppliedJobModel(
        id: '4',
        jobId: 'job_004',
        companyLogo: 'assets/images/hummasoft.png',
        companyName: 'Hummasoft',
        companyFullName: 'PT. Humma Teknologi Indonesia',
        location: 'Malang, Indonesia',
        jobTitle: 'Backend Developer',
        applicantCount: '28 Pelamar',
        duration: '6 Bulan',
        status: 'Under Review',
        appliedDate: '2 weeks ago',
        appliedAt: DateTime.now().subtract(const Duration(days: 14)),
        description: 'We can be mighty. Explore a curated list of companies with less than 150 employees, updated every week.',
        experience: '3-5 years exp.',
        workType: 'Hybrid',
        salary: '\$8k/month',
      ),
    ];
  }
}