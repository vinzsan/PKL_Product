import 'package:flutter/material.dart';

class TaskCheckbox extends StatelessWidget {
  final bool isChecked;
  final double size;
  final VoidCallback? onTap;

  const TaskCheckbox({
    Key? key,
    required this.isChecked,
    this.size = 16,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        margin: const EdgeInsets.only(top: 2),
        decoration: BoxDecoration(
          color: isChecked ? const Color(0xFF4CAF50) : Colors.transparent,
          border: Border.all(
            color: isChecked ? const Color(0xFF4CAF50) : const Color(0xFFBDBDBD),
            width: size > 20 ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(size > 20 ? 5 : 3),
        ),
        child: isChecked
            ? Icon(
                Icons.check,
                color: Colors.white,
                size: size > 20 ? 16 : 10,
              )
            : null,
      ),
    );
  }
}