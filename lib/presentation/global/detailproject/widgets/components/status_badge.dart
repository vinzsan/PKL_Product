import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final IconData icon;
  final Color color;

  const StatusBadge({
    Key? key,
    required this.status,
    required this.icon,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 4),
        Text(
          status,
          style: TextStyle(
            color: color,
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}