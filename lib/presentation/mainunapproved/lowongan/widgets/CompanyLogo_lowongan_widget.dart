import 'package:flutter/material.dart';

class CompanyLogolowonganWidget extends StatelessWidget {
  final String? logoPath;
  final double size;

  const CompanyLogolowonganWidget({
    super.key,
    this.logoPath,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: _buildLogoContent(),
    );
  }

  Widget _buildLogoContent() {
    if (logoPath != null && logoPath!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          logoPath!,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return _buildPlaceholderIcon();
          },
        ),
      );
    }
    return _buildPlaceholderIcon();
  }

  Widget _buildPlaceholderIcon() {
    return Icon(
      Icons.business_rounded,
      color: Colors.grey[400],
      size: 28,
    );
  }
}