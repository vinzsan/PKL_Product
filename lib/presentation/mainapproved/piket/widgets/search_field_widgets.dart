import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';

/// Widget Custom Search Field untuk mencari jadwal piket
///
/// Widget ini menerima:
/// - [controller] - TextEditingController untuk mengelola input text
/// - [onChanged] - Callback ketika ada perubahan text di search field
class SearchField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const SearchField({Key? key, this.controller, this.onChanged})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 297,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 200, 199, 199),
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: 'Cari nama atau hari',
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
        ),
      ),
    );
  }
}