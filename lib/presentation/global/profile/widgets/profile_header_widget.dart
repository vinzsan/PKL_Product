import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final File? profileImage;
  final String? profileImageUrl; // ✅ NEW: URL from server
  final String name;
  final String school;
  final String role;

  const ProfileHeaderWidget({
    super.key,
    this.profileImage,
    this.profileImageUrl, // ✅ NEW
    required this.name,
    required this.school,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Profile Image - ✅ SUPPORT NETWORK IMAGE
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0x40182433),
          ),
          child: Center(
            child: Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF1E3A5F),
              ),
              child: ClipOval(
                child: _buildProfileImage(),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),

        // Profile Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                school,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.grey,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),

        const SizedBox(width: 8),

        // Role Badge
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF9DCDFF),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            role,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF004A99),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  /// ✅ BUILD PROFILE IMAGE - SUPPORT LOCAL & NETWORK
  Widget _buildProfileImage() {
    // Priority 1: Local file (just picked)
    if (profileImage != null) {
      return Image.file(
        profileImage!,
        width: 70,
        height: 70,
        fit: BoxFit.cover,
      );
    }
    
    // Priority 2: Network URL (from server)
    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: profileImageUrl!,
        width: 70,
        height: 70,
        fit: BoxFit.cover,
        placeholder: (context, url) => const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        ),
        errorWidget: (context, url, error) => const Icon(
          Icons.person,
          color: Colors.white,
          size: 40,
        ),
      );
    }
    
    // Priority 3: Default icon
    return const Icon(
      Icons.person,
      color: Colors.white,
      size: 40,
    );
  }
}