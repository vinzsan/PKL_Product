import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/filter/controllers/filter_controllers.dart';
import 'package:pkl_hummatech/presentation/global/filter/widgets/filter_dropdown_widgets.dart';
import 'package:pkl_hummatech/presentation/global/filter/widgets/filter_header__widgets.dart';
import 'package:pkl_hummatech/presentation/global/filter/widgets/job_list_widgets.dart';
import 'package:pkl_hummatech/presentation/global/filter/widgets/search_widgets.dart';
import 'package:pkl_hummatech/presentation/global/filter/widgets/tab_selector_widgets.dart';
import 'package:pkl_hummatech/presentation/global/notification/pages/notification_page.dart';

class FilterView extends GetView<FilterController> {
  const FilterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D5EF4),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(child: _buildFilterContent()),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 50, bottom: 20),
      decoration: const BoxDecoration(color: Color(0xFF0D5EF4)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Greeting Section
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Halo',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFFFFFFFF),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Reivan Elsyafir P',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: Color(0xFFFFFFFF),
                ),
              ),
            ],
          ),
          // Notification Button
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationPage(),
                ),
              );
            },
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF3E80F3).withOpacity(0.8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.notifications_outlined,
                    color: Colors.white,
                    size: 24,
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF4545),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterContent() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FilterHeader(onClose: controller.closeFilter),
            const SizedBox(height: 24),
            Obx(
              () => TabSelector(
                selectedTab: controller.selectedTab.value,
                onTabChanged: controller.changeTab,
              ),
            ),
            const SizedBox(height: 24),
            Obx(
              () => FilterDropdown(
                selectedFilter: controller.selectedFilter.value,
                onFilterChanged: controller.updateFilter,
                filterOptions: controller.filterOptions,
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => Search(
                searchController: controller.searchController,
                hintText: controller.searchHintText,
                onSearchChanged: controller.updateSearchQuery,
                onFilterPressed: () {},
              ),
            ),
            const SizedBox(height: 16),
            Obx(() => JobsList(data: controller.filteredData)),
          ],
        ),
      ),
    );
  }
}
