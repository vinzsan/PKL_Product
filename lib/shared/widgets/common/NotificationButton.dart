import 'package:flutter/material.dart';

class NotificationButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool showBadge;
  final String iconAsset;
  final Color? backgroundColor;
  final double size;

  const NotificationButton({
    super.key,
    this.onPressed,
    this.showBadge = true,
    this.iconAsset = 'assets/images/logo/lonceng.png',
    this.backgroundColor,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? const Color(0xFF3E80F3).withOpacity(0.8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              iconAsset,
              width: 24,
              height: 24,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.notifications,
                  size: 24,
                  color: Colors.white,
                );
              },
            ),
            if (showBadge)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF4545),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}