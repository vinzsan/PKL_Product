import 'package:flutter/material.dart';

class StatusBadgeRiwayatPresentasiWidget extends StatelessWidget {
  final String text;

  const StatusBadgeRiwayatPresentasiWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = text.toLowerCase() == 'selesai';

    final Color bgColor = isCompleted
        ? const Color(0xFFD9F5DF) // Hijau muda
        : const Color(0xFFFFE6C7); // Oranye muda

    final Color textColor = isCompleted
        ? const Color(0xFF2E9F48) // Hijau tua
        : const Color(0xFFE28A00); // Oranye tua

    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(50),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}