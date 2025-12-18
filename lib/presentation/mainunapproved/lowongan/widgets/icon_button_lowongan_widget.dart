import 'package:flutter/material.dart';

class IconButtonlowonganWidget extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final double padding;
  final double borderRadius;
  final double iconSize;
  final Color? iconColor;
  final Widget? badge;

  const IconButtonlowonganWidget({
    super.key,
    required this.icon,
    required this.onTap,
    this.backgroundColor,
    this.padding = 8,
    this.borderRadius = 10,
    this.iconSize = 24,
    this.iconColor,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              icon,
              size: iconSize,
              color: iconColor ?? Colors.white,
            ),
            if (badge != null)
              Positioned(
                right: -6,
                top: -6,
                child: badge!,
              ),
          ],
        ),
      ),
    );
  }
}