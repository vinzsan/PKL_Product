import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/controllers/home_lowongan_controller.dart';
import 'package:pkl_hummatech/shared/widgets/common/CustomSearchBarr.dart';
import 'package:pkl_hummatech/shared/widgets/common/FilterButton.dart';

class LowonganSearchSection extends StatelessWidget {
  final HomeLowonganController controller;
  final VoidCallback onSearchTap;
  final VoidCallback onFilterPressed;

  const LowonganSearchSection({
    super.key,
    required this.controller,
    required this.onSearchTap,
    required this.onFilterPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -25,
      left: 20,
      right: 20,
      child: Row(
        children: [
          Expanded(
            child: CustomSearchBarr(
              searchController: controller.searchController,
              onSearchTap: onSearchTap,
              onSearchChanged: controller.handleSearchChanged,
              hintText: 'Search job, company, etc..',
              onFilterPressed: () {},
            ),
          ),
          const SizedBox(width: 12),
          FilterButton(onPressed: onFilterPressed),
        ],
      ),
    );
  }
}