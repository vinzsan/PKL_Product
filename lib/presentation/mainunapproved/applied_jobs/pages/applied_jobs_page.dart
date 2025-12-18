import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/controllers/applied_jobs_controller.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/widgets/applied_job_card.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/widgets/status_filter_chips.dart';

class AppliedJobsPage extends GetView<AppliedJobsController> {
  const AppliedJobsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildFilterChips(),
            _buildJobsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.arrow_back_ios,
                size: 20,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          Expanded(
            child: const Text(
              'Applied Jobs',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          // Placeholder untuk balance layout
          const SizedBox(width: 36),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[100]!,
            width: 1,
          ),
        ),
      ),
      child: Obx(() => StatusFilterChips(
            selectedFilter: controller.selectedFilter.value,
            allCount: controller.allCount,
            appliedCount: controller.appliedCount,
            acceptedCount: controller.acceptedCount,
            rejectedCount: controller.rejectedCount,
            onFilterSelected: (filter) => controller.setFilter(filter),
          )),
    );
  }

  Widget _buildJobsList() {
    return Expanded(
      child: Container(
        color: const Color(0xFFF8F9FA),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF3B82F6),
              ),
            );
          }

          if (controller.filteredJobs.isEmpty) {
            return _buildEmptyState();
          }

          return RefreshIndicator(
            onRefresh: controller.refreshJobs,
            color: const Color(0xFF3B82F6),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.filteredJobs.length,
              itemBuilder: (context, index) {
                final job = controller.filteredJobs[index];
                return AppliedJobCard(
                  job: job,
                  onTap: () => controller.navigateToDetail(job),
                );
              },
            ),
          );
        }),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.work_off_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Belum ada lamaran',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Anda belum melamar pekerjaan apapun',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}