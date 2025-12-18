import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/profile_controller.dart';
import '../widgets/profile_header_widget.dart';
import '../widgets/profile_menu_item_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Obx(() {
          // ✅ SHOW LOADING
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF0066FF),
              ),
            );
          }
          
          // ✅ SHOW PROFILE
          return RefreshIndicator(
            onRefresh: controller.refreshProfile,
            color: const Color(0xFF0066FF),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo Header
                    Center(
                      child: Image.asset(
                        'assets/images/logo/logo.png',
                        height: 37,
                        width: 144,
                        errorBuilder: (context, error, stackTrace) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0066FF),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Center(
                                  child: Text(
                                    'P',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'KL Hummatech',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text(
                                    'by Hummatech',
                                    style: TextStyle(
                                      fontSize: 7,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Profile Header - ✅ WITH NETWORK IMAGE
                    ProfileHeaderWidget(
                      profileImage: controller.profileImage.value,
                      profileImageUrl: controller.profileImageUrl.value,
                      name: controller.name.value,
                      school: controller.school.value,
                      role: controller.role.value,
                    ),
                    const SizedBox(height: 32),

                    // Menu Items
                    ProfileMenuItemWidget(
                      iconPath: 'assets/icon/detail.png',
                      title: 'Detail Pribadi',
                      onTap: controller.navigateToDetailPribadi,
                    ),
                    const SizedBox(height: 24),

                    ProfileMenuItemWidget(
                      iconPath: 'assets/icon/dataprib.png',
                      title: 'Data Pribadi',
                      onTap: controller.navigateToDataPribadi,
                    ),
                    const SizedBox(height: 24),

                    // Separator line dengan SHADOW
                    Container(
                      width: double.infinity,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    ProfileMenuItemWidget(
                      iconPath: 'assets/icon/notifikasi.png',
                      title: 'Pengaturan Notifikasi',
                      onTap: controller.navigateToNotificationSettings,
                    ),
                    const SizedBox(height: 24),

                    ProfileMenuItemWidget(
                      iconPath: 'assets/icon/gantipw.png',
                      title: 'Ganti Kata Sandi',
                      onTap: controller.navigateToChangePassword,
                    ),
                    const SizedBox(height: 24),

                    // Separator line dengan SHADOW
                    Container(
                      width: double.infinity,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Logout Button
                    Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        width: 145,
                        height: 45,
                        child: ElevatedButton(
                          onPressed: controller.showLogoutDialog,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE53E3E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icon/keluar.png',
                                width: 24,
                                height: 25,
                                color: Colors.white,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.logout,
                                    color: Colors.white,
                                    size: 20,
                                  );
                                },
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Keluar',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}