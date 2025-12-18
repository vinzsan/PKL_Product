import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/notification/controllers/notification_controller.dart';
import 'package:pkl_hummatech/presentation/global/notification/widgets/notification_divider.dart';
import 'package:pkl_hummatech/presentation/global/notification/widgets/notification_item.dart';
import 'package:pkl_hummatech/presentation/global/notification/widgets/notification_section.dart';

class NotificationContent extends StatelessWidget {
  final NotificationController controller;
  final Function(String) onNotificationTap;

  const NotificationContent({
    super.key,
    required this.controller,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        if (controller.notificationGroups.isEmpty) {
          return _buildEmptyState();
        }

        return RefreshIndicator(
          onRefresh: () async {
            controller.refresh();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildNotificationGroups(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No notifications yet',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildNotificationGroups() {
    final widgets = <Widget>[];

    for (var i = 0; i < controller.notificationGroups.length; i++) {
      final group = controller.notificationGroups[i];

      if (i > 0) {
        widgets.add(const NotificationDivider());
        widgets.add(const SizedBox(height: 24));
      }

      widgets.add(NotificationSection(title: group.title));
      widgets.add(const SizedBox(height: 16));

      for (var j = 0; j < group.notifications.length; j++) {
        final notification = group.notifications[j];
        widgets.add(
          NotificationItem(
            notification: notification,
            onTap: () => onNotificationTap(notification.id),
          ),
        );
        if (j < group.notifications.length - 1) {
          widgets.add(const SizedBox(height: 24));
        }
      }

      widgets.add(const SizedBox(height: 24));
    }

    return widgets;
  }
}