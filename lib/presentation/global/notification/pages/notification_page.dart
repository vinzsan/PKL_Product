import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/notification/controllers/notification_controller.dart';
import 'package:pkl_hummatech/presentation/global/notification/widgets/notification_content.dart';
import 'package:pkl_hummatech/presentation/global/notification/widgets/notification_header.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  late final NotificationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = NotificationController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleNotificationTap(String notificationId) {
    _controller.markAsRead(notificationId);
    // TODO: Navigate to notification detail or related page
    debugPrint('Notification tapped: $notificationId');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NotificationHeader(
              onBackPressed: () => Navigator.pop(context),
              unreadCount: _controller.unreadCount,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: NotificationContent(
                controller: _controller,
                onNotificationTap: _handleNotificationTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}