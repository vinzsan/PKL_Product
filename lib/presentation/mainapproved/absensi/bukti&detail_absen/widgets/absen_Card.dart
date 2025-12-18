
import 'package:flutter/material.dart';

class AbsenCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const AbsenCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: const Icon(Icons.check_circle_outline, size: 32),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
    );
  }
}
