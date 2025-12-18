import 'package:flutter/material.dart';

/// Tab toggle widget for Morning/Evening shift selection.
class MorningEveningTab extends StatelessWidget {
  final int index;
  final Function(int) onTap;

  const MorningEveningTab({
    super.key,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFFE7EDFB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: index == 0
                ? Alignment.centerLeft
                : Alignment.centerRight,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            child: Container(
              width: MediaQuery.of(context).size.width / 2 - 16,
              height: 46,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              _tabItem('Morning', 0),
              _tabItem('Evening', 1),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tabItem(String label, int tabIndex) {
    final bool active = index == tabIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(tabIndex),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: active ? FontWeight.bold : FontWeight.w600,
              color: active
                  ? Colors.black
                  : const Color(0xFF3B8FF8), // warna biru saat tidak aktif
            ),
          ),
        ),
      ),
    );
  }
}