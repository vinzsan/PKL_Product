import 'package:flutter/material.dart';

class DetailButton extends StatelessWidget {
  final VoidCallback onTap;

  const DetailButton({
    Key? key,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFF1976D2),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              'Detail',
              style: TextStyle(
                color: Color(0xFF1976D2),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4),
            Icon(
              Icons.chevron_right,
              color: Color(0xFF1976D2),
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}