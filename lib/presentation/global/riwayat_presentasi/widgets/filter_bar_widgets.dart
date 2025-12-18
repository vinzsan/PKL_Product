import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/controllers/riwayat_presentasi_controllers.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/widgets/search_field_widgets.dart';

class FilterBarRiwayatPresentasiWidget extends StatelessWidget {
  final RiwayatPresentasiController controller;

  const FilterBarRiwayatPresentasiWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Row(
          children: [
            Expanded(child: _buildStatusDropdown()),
            const SizedBox(width: 8),
            Expanded(child: _buildMetodeDropdown()),
            const SizedBox(width: 8),
            Expanded(child: _buildSearchField()),
          ],
        );
      },
    );
  }

  Widget _buildStatusDropdown() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black.withOpacity(0.15)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: controller.statusFilter,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          items: controller.statusOptions.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) controller.changeStatusFilter(value);
          },
        ),
      ),
    );
  }

  Widget _buildMetodeDropdown() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black.withOpacity(0.15)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: controller.metodeFilter,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          items: controller.metodeOptions.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) controller.changeMetodeFilter(value);
          },
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return SearchFieldRiwayatPresentasiWidget(
      hintText: 'Cari...',
      onChanged: controller.updateSearch,
    );
  }
}