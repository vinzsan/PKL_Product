import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/controllers/home_lowongan_controller.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/widgets/lowongan_app_bar.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/widgets/lowongan_content.dart';

class HomeLowonganPage extends StatefulWidget {
  const HomeLowonganPage({super.key});

  @override
  State<HomeLowonganPage> createState() => _LowonganPageState();
}

class _LowonganPageState extends State<HomeLowonganPage> {
  late final HomeLowonganController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.put(HomeLowonganController());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Navigation Methods
  void _navigateToNotification() {
    Get.toNamed(AppRoutes.NOTIFICATION);
  }

  void _navigateToSearch() {
    Get.toNamed(AppRoutes.SEARCH);
  }

  void _navigateToFilter() {
    Get.toNamed(AppRoutes.FILTER);
  }

  // ✅ HAPUS: Method ini tidak diperlukan lagi
  // void _navigateToJobDetail() {
  //   Get.toNamed(AppRoutes.LOWONGAN);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              LowonganAppBar(
                userName: 'Reivan Elsyafir P',
                onNotificationPressed: _navigateToNotification,
                showNotificationBadge: true,
              ),
              Expanded(
                child: LowonganContent(
                  controller: _controller,
                  onJobPressed: () {},
                  onSearchTap: _navigateToSearch,
                  onFilterPressed: _navigateToFilter,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}