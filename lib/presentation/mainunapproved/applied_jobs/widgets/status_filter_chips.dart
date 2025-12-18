import 'package:flutter/material.dart';

class StatusFilterChips extends StatelessWidget {
  final String selectedFilter;
  final int allCount;
  final int appliedCount;
  final int acceptedCount;
  final int rejectedCount;
  final Function(String) onFilterSelected;

  const StatusFilterChips({
    super.key,
    required this.selectedFilter,
    required this.allCount,
    required this.appliedCount,
    required this.acceptedCount,
    required this.rejectedCount,
    required this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildFilterChip(
            label: 'All',
            count: allCount,
            isSelected: selectedFilter == 'All',
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'Applied',
            count: appliedCount,
            isSelected: selectedFilter == 'Applied',
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'Accepted',
            count: acceptedCount,
            isSelected: selectedFilter == 'Accepted',
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'Rejected',
            count: rejectedCount,
            isSelected: selectedFilter == 'Rejected',
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required int count,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onFilterSelected(label),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3B82F6) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected 
                ? const Color(0xFF3B82F6) 
                : const Color(0xFFD1D5DB),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFF374151),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: isSelected 
                    ? Colors.white.withOpacity(0.25) 
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : const Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}