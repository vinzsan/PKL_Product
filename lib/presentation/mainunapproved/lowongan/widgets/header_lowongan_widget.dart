import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/widgets/notification_lowongan_badge.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/widgets/search_bar_lowongan_widget.dart';

class HeaderlowonganWidget extends StatelessWidget {
  final String title;
  final VoidCallback onBack;
  final VoidCallback onNotification;
  final VoidCallback onFilter;
  final TextEditingController? searchController;
  final int notificationCount;
  final bool showSearchBar;

  const HeaderlowonganWidget({
    super.key,
    required this.title,
    required this.onBack,
    required this.onNotification,
    required this.onFilter,
    this.searchController,
    this.notificationCount = 0,
    this.showSearchBar = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: showSearchBar ? 16 : 16,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0066FF),
            Color(0xFF3B82F6),
          ],
          stops: [0.0, 0.5],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeaderRow(),
            if (showSearchBar) ...[
              const SizedBox(height: 50),
              _buildSearchRow(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildTitleSection(),
        _buildNotificationButton(),
      ],
    );
  }

  Widget _buildTitleSection() {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
          child: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: 22,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationButton() {
    return GestureDetector(
      onTap: onNotification,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF0066FF),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(
              Icons.notifications_outlined,
              color: Colors.white,
              size: 24,
            ),
            if (notificationCount > 0)
              Positioned(
                right: -6,
                top: -6,
                child: NotificationlowonganBadge(count: notificationCount),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          child: SearchBarlowonganWidget(
            controller: searchController,
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onFilter,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF0066FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.tune,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}