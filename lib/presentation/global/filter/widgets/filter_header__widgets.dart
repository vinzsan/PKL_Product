import 'package:flutter/material.dart';

class FilterHeader extends StatelessWidget {
  final VoidCallback onClose;

  const FilterHeader({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Select Filters',
          style: TextStyle(
            fontFamily: 'PublicSans',
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Color(0xFF121417),
          ),
        ),
        GestureDetector(
          onTap: onClose,
          child: Container(
            width: 32,
            height: 32,
            child: const Icon(Icons.close, size: 24, color: Color(0xFF121417)),
          ),
        ),
      ],
    );
  }
}
