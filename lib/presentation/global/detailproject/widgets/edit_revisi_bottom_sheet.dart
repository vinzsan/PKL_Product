import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/data/models/revisi/revisi_model.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/controllers/revisi_controller.dart';

void showEditRevisiBottomSheet(
  BuildContext context,
  RevisiController controller,
  RevisiModel revisi,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    builder: (_) =>
        EditRevisiBottomSheet(controller: controller, revisi: revisi),
  );
}

class EditRevisiBottomSheet extends StatelessWidget {
  final RevisiController controller;
  final RevisiModel revisi;

  const EditRevisiBottomSheet({
    super.key,
    required this.controller,
    required this.revisi,
  });

  static const double _initialChildSize = 0.85;
  static const double _maxChildSize = 0.9;
  static const double _minChildSize = 0.85;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: _initialChildSize,
      maxChildSize: _maxChildSize,
      minChildSize: _minChildSize,
      builder: (_, scrollController) => _buildContent(scrollController),
    );
  }

  Widget _buildContent(ScrollController scrollController) {
    // Initialize the edit controller with current revisi data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.prepareEditRevisi(revisi);
    });

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDragHandle(),
            const SizedBox(height: 20),
            _buildHeader(),
            const SizedBox(height: 20),
            _buildMentorInfo(),
            const SizedBox(height: 20),
            _buildEditTextField(),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDragHandle() {
    return Center(
      child: Container(
        width: 60,
        height: 5,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Icon(Icons.calendar_today, size: 18, color: Colors.black54),
        const SizedBox(width: 6),
        Text(
          controller.formatToday(),
          style: const TextStyle(fontSize: 13, color: Colors.black87),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFE3F2FD),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'UI/UX Design',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF1976D2),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMentorInfo() {
    return Row(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nama Mentor',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 3),
            Text(
              'Mentor UI/UX Design',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEditTextField() {
    return GetBuilder<RevisiController>(
      builder: (ctrl) => TextField(
        controller: ctrl.editTextController,
        maxLines: 8,
        decoration: InputDecoration(
          hintText:
              'Edit revisi kamu\n\nItem akan dipisahkan dengan baris baru',
          alignLabelWithHint: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        style: const TextStyle(fontSize: 14),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          controller.saveEditedRevisi(revisi);
          Get.back();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1976D2),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Simpan Perubahan',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
