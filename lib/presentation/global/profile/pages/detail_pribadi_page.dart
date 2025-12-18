import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/profile/widgets/profile_image_widget.dart';
import '../controllers/detail_pribadi_controller.dart';

class DetailPribadiPage extends StatelessWidget {
  const DetailPribadiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailPribadiController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Image.asset(
          'assets/images/logo/logo.png',
          height: 37,
          width: 144,
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'PKL Hummatech',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            );
          },
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 32),

              // Profile Image Section dengan border biru
              Obx(() => Stack(
                    alignment: Alignment.center,
                    children: [
                      // Outer border (biru muda)
                      Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFADD8E6),
                            width: 8,
                          ),
                        ),
                      ),
                      // Profile image dengan camera icon (sudah ada di ProfileImageDetailWidget)
                      ProfileImageDetailWidget(
                        profileImage: controller.profileImage.value,
                        onTap: controller.showImageSourceDialog,
                      ),
                    ],
                  )),
              const SizedBox(height: 16),

              // Role Badge
              Obx(() => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFB3D9FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      controller.role.value,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0066CC),
                      ),
                    ),
                  )),
              const SizedBox(height: 20),

              // Info Container dengan border dan shadow abu-abu
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFD1D5DB),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD1D5DB).withOpacity(0.5),
                      blurRadius: 8,
                      spreadRadius: 0,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Edit Button
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: controller.navigateToEditInfo,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE5CC),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Edit Informasi',
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFFFF9933),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Info Fields
                    Obx(() => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow('Nama', controller.name.value),
                            const SizedBox(height: 16),
                            _buildInfoRow('Sekolah', controller.school.value),
                            const SizedBox(height: 16),
                            _buildInfoRow('Jurusan', controller.major.value),
                            const SizedBox(height: 16),
                            _buildInfoRow('NISN / NIM', controller.nisn.value),
                            const SizedBox(height: 16),
                            _buildInfoRow('Alamat', controller.address.value),
                            const SizedBox(height: 16),
                            _buildInfoRow('No HP', controller.phone.value),
                            const SizedBox(height: 16),
                            _buildInfoRow('Tempat Lahir :', controller.birthPlace.value),
                            const SizedBox(height: 16),
                            _buildInfoRow('Tanggal Lahir :', controller.birthDate.value),
                          ],
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF000000),
            height: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Color(0xFF6B7280),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}