import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pkl_hummatech/data/models/revisi/revisi_model.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/controllers/revisi_controller.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/components/checklist_item.dart';

class RevisiDetailBottomSheet extends StatelessWidget {
  final RevisiModel revisi;

  const RevisiDetailBottomSheet({Key? key, required this.revisi})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              _buildDragHandle(),
              const SizedBox(height: 20),
              _buildStatusBox(),
              const SizedBox(height: 20),
              Expanded(child: _buildChecklistItems(scrollController)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDragHandle() {
    return Container(
      width: 100,
      height: 5,
      decoration: BoxDecoration(
        color: const Color(0xFFBDBDBD),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _buildStatusBox() {
    // ✅ FIX: Format tanggal tanpa locale 'id_ID'
    // Gunakan format default atau manual translation
    final now = DateTime.now();
    final formattedDate = _formatIndonesianDate(now);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.access_time_rounded,
            color: Color(0xFFEF4444),
            size: 24,
          ),
          const SizedBox(width: 12),
          const Text(
            'Belum Selesai',
            style: TextStyle(
              color: Color(0xFFEF4444),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.calendar_today_outlined,
            color: Colors.black54,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            formattedDate,
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ✅ FIX: Manual Indonesian date formatting (tanpa intl locale)
  String _formatIndonesianDate(DateTime date) {
    final months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  Widget _buildChecklistItems(ScrollController scrollController) {
    final controller = Get.find<RevisiController>();
    final tasks = revisi.tasks;

    return GetBuilder<RevisiController>(
      builder: (ctrl) {
        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: ChecklistItem(
                text: tasks[index].name,
                isChecked: ctrl.checkedItems[index],
                onTap: () => ctrl.toggleCheckItem(index),
              ),
            );
          },
        );
      },
    );
  }
}