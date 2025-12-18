import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/controllers/riwayat_presentasi_controllers.dart';

class PaginationRiwayatPresentasiWidget extends StatelessWidget {
  final RiwayatPresentasiController controller;

  const PaginationRiwayatPresentasiWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        if (controller.totalPages <= 0) {
          return const SizedBox.shrink();
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildArrowButton(
              icon: Icons.chevron_left,
              enabled: controller.currentPage > 1,
              onTap: () => controller.changePage(controller.currentPage - 1),
              isLeft: true,
            ),
            ..._buildPageButtons(),
            _buildArrowButton(
              icon: Icons.chevron_right,
              enabled: controller.currentPage < controller.totalPages,
              onTap: () => controller.changePage(controller.currentPage + 1),
              isRight: true,
            ),
          ],
        );
      },
    );
  }

  List<Widget> _buildPageButtons() {
    List<Widget> buttons = [];
    int totalPages = controller.totalPages;
    int currentPage = controller.currentPage;

    // Show max 5 page buttons
    int start = (currentPage - 2).clamp(1, totalPages);
    int end = (currentPage + 2).clamp(1, totalPages);

    // Adjust range if at the beginning or end
    if (end - start < 4) {
      if (start == 1) {
        end = (start + 4).clamp(1, totalPages);
      } else if (end == totalPages) {
        start = (end - 4).clamp(1, totalPages);
      }
    }

    for (int i = start; i <= end; i++) {
      buttons.add(_buildPageButton(i));
    }

    return buttons;
  }

  Widget _buildPageButton(int page) {
    bool selected = page == controller.currentPage;

    return GestureDetector(
      onTap: () => controller.changePage(page),
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF2563EB) : Colors.white,
          border: Border.all(
            color: selected ? const Color(0xFF2563EB) : Colors.grey.shade300,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          '$page',
          style: TextStyle(
            fontSize: 14,
            color: selected ? Colors.white : Colors.black87,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildArrowButton({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
    bool isLeft = false,
    bool isRight = false,
  }) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        margin: EdgeInsets.only(
          left: isLeft ? 0 : 4,
          right: isRight ? 0 : 4,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300, width: 1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          size: 20,
          color: enabled ? Colors.black87 : Colors.grey.shade400,
        ),
      ),
    );
  }
}