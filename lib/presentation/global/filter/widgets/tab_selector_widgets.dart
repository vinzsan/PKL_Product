import 'package:flutter/material.dart';

class TabSelector extends StatelessWidget {
  final int selectedTab;
  final Function(int) onTabChanged;

  const TabSelector({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildTab(
          title: 'Magang',
          index: 0,
          width: 60,
        ),
        const SizedBox(width: 32),
        _buildTab(
          title: 'Perusahaan',
          index: 1,
          width: 90,
        ),
      ],
    );
  }

  Widget _buildTab({
    required String title,
    required int index,
    required double width,
  }) {
    final isSelected = selectedTab == index;

    return GestureDetector(
      onTap: () => onTabChanged(index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              fontSize: 16,
              color: isSelected
                  ? const Color(0xFF121417)
                  : const Color(0xFF637D87),
            ),
            child: Text(title),
          ),
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: width,
            height: isSelected ? 3 : 2,
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF0D5EF4)
                  : const Color(0xFFDBE3E5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}