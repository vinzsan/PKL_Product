import 'package:flutter/material.dart';

class NotificationHeader extends StatelessWidget {
  final VoidCallback onBackPressed;
  final int unreadCount;

  const NotificationHeader({
    super.key,
    required this.onBackPressed,
    this.unreadCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, top: 37, right: 24),
      child: Row(
        children: [
          _buildBackButton(),
          const Spacer(),
          _buildTitle(),
          const Spacer(),
          if (unreadCount > 0) _buildUnreadBadge(),
        ],
      ),
    );
  }

  Widget _buildBackButton() {
    return GestureDetector(
      onTap: onBackPressed,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        child: const Icon(
          Icons.arrow_back,
          color: Colors.black,
          size: 24,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'Notifications',
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
        fontSize: 24,
        color: Color(0xFF0069AB),
      ),
    );
  }

  Widget _buildUnreadBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0D5EF4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$unreadCount',
        style: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: Colors.white,
        ),
      ),
    );
  }
}