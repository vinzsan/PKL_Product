import 'package:flutter/material.dart';
import 'task_checkbox.dart';

class ChecklistItem extends StatelessWidget {
  final String text;
  final bool isChecked;
  final VoidCallback onTap;

  const ChecklistItem({
    Key? key,
    required this.text,
    required this.isChecked,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TaskCheckbox(isChecked: isChecked, size: 22, onTap: onTap),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}