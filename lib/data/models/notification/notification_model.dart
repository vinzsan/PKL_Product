class NotificationModel {
  final String id;
  final String iconPath;
  final String title;
  final String description;
  final DateTime timestamp;
  final bool isRead;

  const NotificationModel({
    required this.id,
    required this.iconPath,
    required this.title,
    required this.description,
    required this.timestamp,
    this.isRead = false,
  });

  NotificationModel copyWith({
    String? id,
    String? iconPath,
    String? title,
    String? description,
    DateTime? timestamp,
    bool? isRead,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      iconPath: iconPath ?? this.iconPath,
      title: title ?? this.title,
      description: description ?? this.description,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}

class NotificationGroup {
  final String title;
  final List<NotificationModel> notifications;

  const NotificationGroup({
    required this.title,
    required this.notifications,
  });
}