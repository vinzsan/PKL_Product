import 'dart:io';
import 'package:flutter/material.dart';

class ProfileImageDetailWidget extends StatelessWidget {
  final File? profileImage;
  final VoidCallback onTap;

  const ProfileImageDetailWidget({
    super.key,
    this.profileImage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Shadow Effect - DITAMBAHKAN
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                spreadRadius: 5,
                offset: const Offset(0, 10),
              ),
            ],
          ),
        ),

        // Background Circle (outer)
        Container(
          width: 150,
          height: 150,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFB8C5D6),
          ),
        ),

        // Profile Circle (inner)
        Container(
          width: 135,
          height: 135,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF1E3A5F),
          ),
          child: ClipOval(
            child: profileImage != null
                ? Image.file(
                    profileImage!,
                    width: 135,
                    height: 135,
                    fit: BoxFit.cover,
                  )
                : const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 70,
                  ),
          ),
        ),

        // Camera Icon
        Positioned(
          bottom: 10,
          right: 10,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.camera_alt,
                size: 20,
                color: Colors.black87,
              ),
            ),
          ),
        ),
      ],
    );
  }
}