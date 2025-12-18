import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/presentation/main_controller.dart';

class ApprovedBottomNav extends StatelessWidget {
  const ApprovedBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    // Get controller dari MainWrapper
    final controller = Get.find<MainWrapperController>();

    final List<String> icons = [
      'assets/icon/project.png',
      'assets/icon/absensi.png',
      'assets/icon/home.png',
      'assets/icon/piket.png',
      'assets/icon/profile.png',
    ];

    final List<String> labels = [
      "Projek",
      "Absensi",
      "Home",
      "Piket",
      "Profile",
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: SafeArea(
        top: false,
        child: Obx(() {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(icons.length, (index) {
              final bool isSelected = controller.currentIndex.value == index;

              return Expanded(
                child: GestureDetector(
                  onTap: () => controller.changeTab(index),
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Top indicator
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          width: isSelected ? 40 : 0,
                          height: 3,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Icon
                        Image.asset(
                          icons[index],
                          width: 24,
                          height: 24,
                          color: isSelected
                              ? AppColors.navSelected
                              : AppColors.navUnselected,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              _getIconFallback(index),
                              size: 24,
                              color: isSelected
                                  ? AppColors.navSelected
                                  : AppColors.navUnselected,
                            );
                          },
                        ),
                        const SizedBox(height: 4),
                        // Label
                        Text(
                          labels[index],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: isSelected
                                ? AppColors.navSelected
                                : AppColors.navUnselected,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          );
        }),
      ),
    );
  }

  IconData _getIconFallback(int index) {
    switch (index) {
      case 0:
        return Icons.folder_outlined;
      case 1:
        return Icons.check_circle_outline;
      case 2:
        return Icons.home_outlined;
      case 3:
        return Icons.cleaning_services_outlined;
      case 4:
        return Icons.person_outline;
      default:
        return Icons.help_outline;
    }
  }
}