import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/data/models/jurnal/jurnalmodel.dart';
import 'package:pkl_hummatech/presentation/global/jurnal/controllers/jurnal_controller.dart';
import 'package:pkl_hummatech/presentation/global/jurnal/widgets/jurnal_widgets.dart';

class JurnalView extends StatelessWidget {
  final JurnalController controller = Get.put(JurnalController());

  JurnalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          const SizedBox(height: 50),
          
          // ✅ CARD TAMBAH JURNAL (ORIGINAL - TIDAK ADA PERUBAHAN)
          Transform.translate(
            offset: const Offset(0, -28),
            child: Center(
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 340),
                padding: const EdgeInsets.symmetric(vertical: 25),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  border: Border.all(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.TAMBAH_JURNAL),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40, 
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.menu_book_outlined,
                          size: 34,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Tambah Jurnal',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // BODY
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Instructions', 
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 15),

              // Instructions Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  JurnalInstructionWidget(
                    color: AppColors.primaryLight, 
                    text: 'Mengisi',
                  ),
                  JurnalInstructionWidget(
                    color: AppColors.lightPink, 
                    text: 'Tidak Mengisi',
                  ),
                  JurnalInstructionWidget(
                    color: AppColors.success, 
                    text: 'Mengikuti Acara',
                  ),
                ],
              ),

              const SizedBox(height: 30),
              
              const Text(
                'History Jurnal', 
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 15),

              // Filter and Search Row
              Row(
                children: [
                  // Filter Button
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.filter_alt_outlined,
                        size: 22, 
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Date Filter Button
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, 
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: const [
                          Icon(
                            Icons.calendar_today,
                            size: 18, 
                            color: AppColors.textPrimary,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Tanggal', 
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Search Field
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, 
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Cari...',
                          icon: Icon(Icons.search, size: 22),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // History List
              Obx(
                () => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.history.length,
                  itemBuilder: (context, index) {
                    final item = controller.history[index];
                    return JurnalHistoryCard(
                      name: item['name'],
                      date: item['date'],
                      status: item['status'],
                      onEdit: () {
                        // Convert map to JournalModel for editing
                        final journalModel = JournalModel(
                          title: item['name'],
                          description: item['deskripsi'] ?? 
                                      item['description'] ?? '',
                          date: item['date'],
                          status: item['status'],
                          filePath: item['filePath'] as String?,
                        );
                        Get.toNamed(
                          AppRoutes.TAMBAH_JURNAL, 
                          arguments: journalModel,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}