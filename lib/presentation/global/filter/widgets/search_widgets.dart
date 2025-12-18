import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  final TextEditingController? searchController;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onSearchTap;
  final VoidCallback? onFilterPressed;
  final String hintText;

  const Search({
    super.key,
    this.searchController,
    this.onSearchChanged,
    this.onSearchTap,
    this.onFilterPressed,
    this.hintText = 'Search job, company, etc..',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSearchTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: const Color(0xFFF0F2F5),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            const Icon(Icons.search, size: 22, color: Color(0xFF8F9298)),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: searchController,
                onChanged: onSearchChanged,
                enabled: onSearchTap == null,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w300,
                    fontSize: 14,
                    color: Color(0xFF8F9298),
                  ),
                  border: InputBorder.none,
                ),
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: Color(0xFF121417),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}