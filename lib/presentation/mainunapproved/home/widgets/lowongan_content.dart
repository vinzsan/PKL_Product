import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/controllers/home_lowongan_controller.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/widgets/lowongan_job_list.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/widgets/lowongan_job_recommendations.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/widgets/lowongan_search_section.dart';

class LowonganContent extends StatelessWidget {
  final HomeLowonganController controller;
  final VoidCallback onJobPressed;
  final VoidCallback onSearchTap;
  final VoidCallback onFilterPressed;

  const LowonganContent({
    super.key,
    required this.controller,
    required this.onJobPressed,
    required this.onSearchTap,
    required this.onFilterPressed,
  });

  static const double _horizontalPadding = 20;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none, // Allow search section to overflow
      children: [
        Container(
          color: Colors.white,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 30, // Adjusted padding for search section at top
                left: _horizontalPadding,
                right: _horizontalPadding,
                bottom: _horizontalPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Rekomendasi Lowongan'),
                  const SizedBox(height: 16),
                  LowonganJobRecommendations(
                    jobData: controller.jobData,
                    onJobPressed: onJobPressed,
                  ),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Daftar Lowongan', fontSize: 18),
                  const SizedBox(height: 16),
                  LowonganJobList(
                    jobData: controller.jobData,
                    onJobPressed: onJobPressed,
                  ),
                ],
              ),
            ),
          ),
        ),
        LowonganSearchSection(
          controller: controller,
          onSearchTap: onSearchTap,
          onFilterPressed: onFilterPressed,
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, {double fontSize = 20}) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w500,
        fontSize: fontSize,
        color: const Color(0xFF070C19),
      ),
    );
  }
}