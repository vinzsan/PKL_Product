import 'package:flutter/material.dart';
import 'package:pkl_hummatech/data/models/notification/notification_model.dart';

class NotificationItem extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback? onTap;

  const NotificationItem({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: notification.isRead ? Colors.transparent : const Color(0xFFF5F8FF),
          border: Border(
            left: BorderSide(
              color: notification.isRead ? Colors.transparent : const Color(0xFF0D5EF4),
              width: 3,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildIcon(),
              const SizedBox(width: 12),
              Expanded(child: _buildContent()),
              if (!notification.isRead) _buildUnreadIndicator(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Image.asset(
      notification.iconPath,
      width: 24,
      height: 24,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: const Color(0xFF0D5EF4).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.notifications,
            size: 16,
            color: Color(0xFF0D5EF4),
          ),
        );
      },
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          notification.title,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: notification.isRead ? FontWeight.w500 : FontWeight.w600,
            fontSize: 14,
            color: const Color(0xFF0D5EF4),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          notification.description,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: Color(0xFF808080),
          ),
        ),
      ],
    );
  }

  Widget _buildUnreadIndicator() {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFF0D5EF4),
        shape: BoxShape.circle,
      ),
    );
  }
}