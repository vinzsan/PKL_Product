import 'package:flutter/material.dart';

class ProfileMenuItemWidget extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback onTap;

  const ProfileMenuItemWidget({
    super.key,
    required this.iconPath,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 4.0),
        child: Row(
          children: [
            // Icon dari Assets - Fixed width
            SizedBox(
              width: 30,
              child: Image.asset(
                iconPath,
                width: 30,
                height: 30,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 18,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),

            // Title - CENTERED di antara icon dan arrow
            Expanded(
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            // Arrow Icon - Fixed width
            const SizedBox(
              width: 30,
              child: Icon(
                Icons.chevron_right,
                size: 26,
                color: Color(0xFF4D5765),
              ),
            ),
          ],
        ),
      ),
    );
  }
}