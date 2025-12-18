import 'package:flutter/material.dart';

class MethodBadgeRiwayatPresentasiWidget extends StatelessWidget {
  final String text;

  const MethodBadgeRiwayatPresentasiWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF4A5460),
        borderRadius: BorderRadius.circular(30),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
          color: Color(0xFFD9D9D9),
        ),
      ),
    );
  }
}