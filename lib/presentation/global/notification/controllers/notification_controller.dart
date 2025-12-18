import 'package:flutter/material.dart';
import 'package:pkl_hummatech/data/models/notification/notification_model.dart';

class NotificationController extends ChangeNotifier {
  List<NotificationGroup> _notificationGroups = [];

  NotificationController() {
    _loadNotifications();
  }

  List<NotificationGroup> get notificationGroups => _notificationGroups;

  int get unreadCount {
    return _notificationGroups.fold(
      0,
      (sum, group) => sum + group.notifications.where((n) => !n.isRead).length,
    );
  }

  void _loadNotifications() {
    // Sample data - should be replaced with API call
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    final june7 = DateTime(2025, 6, 7);

    _notificationGroups = [
      NotificationGroup(
        title: 'Today',
        notifications: [
          NotificationModel(
            id: '1',
            iconPath: 'assets/icon/diskon.png',
            title: '30% Special Discount!',
            description: 'Special promotion only valid today.',
            timestamp: now,
            isRead: false,
          ),
        ],
      ),
      NotificationGroup(
        title: 'Yesterday',
        notifications: [
          NotificationModel(
            id: '2',
            iconPath: 'assets/icon/wallet.png',
            title: 'Top Up E-wallet Successfully!',
            description: 'You have top up your e-wallet.',
            timestamp: yesterday,
            isRead: false,
          ),
          NotificationModel(
            id: '3',
            iconPath: 'assets/icon/locationnotif.png',
            title: 'New Service Available!',
            description: 'Now you can track order in real-time.',
            timestamp: yesterday,
            isRead: false,
          ),
        ],
      ),
      NotificationGroup(
        title: 'June 7, 2025',
        notifications: [
          NotificationModel(
            id: '4',
            iconPath: 'assets/icon/kredit.png',
            title: 'Credit Card Connected!',
            description: 'Credit card has been linked.',
            timestamp: june7,
            isRead: true,
          ),
          NotificationModel(
            id: '5',
            iconPath: 'assets/icon/user.png',
            title: 'Account Setup Successfully!',
            description: 'Your account has been created.',
            timestamp: june7,
            isRead: true,
          ),
        ],
      ),
    ];
    notifyListeners();
  }

  void markAsRead(String notificationId) {
    for (var group in _notificationGroups) {
      final index = group.notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        final updatedNotification = group.notifications[index].copyWith(isRead: true);
        group.notifications[index] = updatedNotification;
        notifyListeners();
        break;
      }
    }
  }

  void markAllAsRead() {
    for (var group in _notificationGroups) {
      for (var i = 0; i < group.notifications.length; i++) {
        group.notifications[i] = group.notifications[i].copyWith(isRead: true);
      }
    }
    notifyListeners();
  }

  void deleteNotification(String notificationId) {
    for (var group in _notificationGroups) {
      group.notifications.removeWhere((n) => n.id == notificationId);
    }
    _notificationGroups.removeWhere((group) => group.notifications.isEmpty);
    notifyListeners();
  }

  void refresh() {
    _loadNotifications();
  }
}