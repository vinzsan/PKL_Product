import 'package:flutter/material.dart';

class NotificationDivider extends StatelessWidget {
  const NotificationDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 1,
        color: const Color(0xFFE5E5E5),
      ),
    );
  }
}