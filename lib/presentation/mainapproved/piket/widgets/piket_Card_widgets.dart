import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';

class PiketCard extends StatelessWidget {
  final String day;
  final String people;

  const PiketCard({super.key, required this.day, required this.people});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(top: 6, bottom: 6),

      color: AppColors.backgroundBlue, // Warna #F7FAFC
      shape: const Border(
        top: BorderSide(color: Color.fromARGB(255, 194, 194, 194), width: 1),
        bottom: BorderSide(color: Color.fromARGB(255, 194, 194, 194), width: 1),
      ),

      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 236, 236, 236),
                borderRadius: BorderRadius.circular(8), // Fixed borderRadius
              ),
              child: const Icon(
                Icons.calendar_today,
                size: 26,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 16),

            /// TEXT AREA
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    day,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    people,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
