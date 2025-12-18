import 'package:flutter/material.dart';
import 'package:pkl_hummatech/shared/widgets/common/NotificationButton.dart';

class HeaderSection extends StatelessWidget {
  final String userName;
  final VoidCallback? onNotificationPressed;
  final bool showNotificationBadge;

  const HeaderSection({
    super.key,
    required this.userName,
    this.onNotificationPressed,
    this.showNotificationBadge = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 189,
      decoration: const BoxDecoration(color: Color(0xFF0D5EF4)),
      child: Stack(
        children: [
          const Positioned(
            left: 20,
            top: 90,
            child: Text(
              'Halo',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ),
          Positioned(
            left: 20,
            top: 110,
            child: Text(
              userName,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ),
          Positioned(
            right: 13,
            top: 75,
            child: NotificationButton(
              onPressed: onNotificationPressed,
              showBadge: showNotificationBadge,
            ),
          ),
        ],
      ),
    );
  }
}
