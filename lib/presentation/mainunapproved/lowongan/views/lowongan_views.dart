import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/controllers/lowongan_controllers.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/widgets/empty_state_lowongan_widget.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/widgets/header_lowongan_widget.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/widgets/job_card_lowongan_widget.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/widgets/loading_lowongan_widgets.dart';

class LowonganViews extends GetView<LowonganControllers> {
  const LowonganViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          _buildHeader(),
          _buildJobList(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Obx(() => HeaderlowonganWidget(
          title: 'Cari Lowongan',
          onBack: controller.handleBack,
          onNotification: controller.handleNotification,
          onFilter: controller.handleFilter,
          searchController: controller.searchController,
          notificationCount: controller.notificationCount.value,
          showSearchBar: true,
        ));
  }

  Widget _buildJobList() {
    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF3B82F6),
              Color(0xFF6699FF),
              Color(0xFFF8FBFF),
              Color(0xFFFFFFFF),
            ],
            stops: [0.0, 0.08, 0.25, 0.5],
          ),
        ),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const LoadinglowonganWidget();
          }

          if (controller.filteredJobs.isEmpty) {
            return const EmptyStatelowonganWidget(
              message: 'Tidak ada lowongan ditemukan',
            );
          }

          return _buildJobListView();
        }),
      ),
    );
  }

  Widget _buildJobListView() {
    return RefreshIndicator(
      onRefresh: controller.refreshJobs,
      color: const Color(0xFF2563EB),
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
        itemCount: controller.filteredJobs.length,
        itemBuilder: (context, index) {
          final job = controller.filteredJobs[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: JobCarlowongandWidget(
              job: job,
              onTap: () => controller.handleJobClick(job),
            ),
          );
        },
      ),
    );
  }
}