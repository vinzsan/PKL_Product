import 'package:flutter/material.dart';
import 'package:pkl_hummatech/shared/widgets/common/Header.dart';

class LowonganAppBar extends StatelessWidget {
  final String userName;
  final VoidCallback onNotificationPressed;
  final bool showNotificationBadge;

  const LowonganAppBar({
    super.key,
    required this.userName,
    required this.onNotificationPressed,
    this.showNotificationBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return HeaderSection(
      userName: userName,
      onNotificationPressed: onNotificationPressed,
      showNotificationBadge: showNotificationBadge,
    );
  }
}