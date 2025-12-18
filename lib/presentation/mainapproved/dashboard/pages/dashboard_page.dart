import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/views/dashboard_views.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/widgets/home_header.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/widgets/home_tab_selector.dart';
import 'package:pkl_hummatech/presentation/global/jurnal/pages/jurnal_page.dart';
import 'package:pkl_hummatech/shared/widgets/navigation/ApprovedBottomNav.dart';
import '../controllers/dashboard_controller.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(
        () => Column(
          children: [
            // Header and Tab Selector section (always visible)
            Stack(
              children: [
                Container(
                  height: 190,
                  color: Colors.transparent,
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: HomeHeader(name: controller.userName.value),
                ),

                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Obx(
                      () => HomeTabSelector(
                        activeIndex: controller.activeTab.value,
                        onTap: controller.changeTab,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Content section - switches between dashboard and journal views
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (controller.activeTab.value == 0) ...[
                      const SizedBox(height: 20),
                      DashboardView(controller: controller),
                      
                    ] else if (controller.activeTab.value == 1) ...[
                      // Show Jurnal View when tab 1 is selected
                      JurnalPage(),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}