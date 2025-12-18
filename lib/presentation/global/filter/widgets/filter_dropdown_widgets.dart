import 'package:flutter/material.dart';

class FilterDropdown extends StatefulWidget {
  final String selectedFilter;
  final Function(String) onFilterChanged;
  final List<String> filterOptions;

  const FilterDropdown({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
    required this.filterOptions,
  });

  @override
  State<FilterDropdown> createState() => _FilterDropdownState();
}

class _FilterDropdownState extends State<FilterDropdown> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return _buildDropdown(
      selectedValue: widget.selectedFilter,
      onChanged: widget.onFilterChanged,
      isPressed: _isPressed,
      onTapDown: () => setState(() => _isPressed = true),
      onTapUp: () => setState(() => _isPressed = false),
    );
  }

  Widget _buildDropdown({
    required String selectedValue,
    required Function(String) onChanged,
    required bool isPressed,
    required VoidCallback onTapDown,
    required VoidCallback onTapUp,
  }) {
    final isPlaceholder = selectedValue == 'Select Filter';

    return GestureDetector(
      onTapDown: (_) => onTapDown(),
      onTapUp: (_) => onTapUp(),
      onTapCancel: () => onTapUp(),
      onTap: () => _showFilterOptions(context, onChanged),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isPressed ? const Color(0xFFF5F5F5) : Colors.white,
          border: Border.all(
            color: isPressed
                ? const Color(0xFF0D5EF4)
                : const Color(0xFFE0E0E0),
            width: isPressed ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: isPressed
              ? [
                  BoxShadow(
                    color: const Color(0xFF0D5EF4).withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                selectedValue,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: isPlaceholder ? FontWeight.w400 : FontWeight.w500,
                  fontSize: 14,
                  color: isPlaceholder
                      ? const Color(0xFF8F9298)
                      : const Color(0xFF121417),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            AnimatedRotation(
              duration: const Duration(milliseconds: 200),
              turns: isPressed ? 0.5 : 0,
              child: Icon(
                Icons.keyboard_arrow_down,
                color: isPressed
                    ? const Color(0xFF0D5EF4)
                    : const Color(0xFF8F9298),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterOptions(BuildContext context, Function(String) onChanged) {
    final options = widget.filterOptions;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // biar modal bisa naik turun tanpa overflow
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.85,
        expand: false,
        builder: (_, controller) => Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              const Text(
                "Select Filter",
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xFF121417),
                ),
              ),

              const Divider(height: 24),

              Expanded(
                child: ListView.builder(
                  controller: controller,
                  itemCount: options.length,
                  itemBuilder: (_, index) {
                    final option = options[index];
                    return ListTile(
                      title: Text(
                        option,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                        ),
                      ),
                      onTap: () {
                        onChanged(option);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
