
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';

class ProjekCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int progress;

  const ProjekCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.progress,
  });

  // Warna card sesuai status
  Color getCardColor() {
    if (progress == 100) return const Color.fromARGB(255, 231, 249, 255);
    if (progress > 0) return const Color.fromARGB(255, 255, 229, 219);
    return const Color.fromARGB(221, 230, 230, 230);
  }

  // Warna icon + border
  Color getMainColor() {
    if (progress == 100) return AppColors.success;
    if (progress > 0) return AppColors.accent;
    return const Color.fromARGB(
      255,
      86,
      85,
      92,
    ); // biar icon terlihat di background abu2
  }

  IconData getStatusIcon() {
    if (progress == 100) return Icons.check_circle_outline;
    if (progress > 0) return Icons.access_time;
    return Icons.lock_outline;
  }

  String getStatusLabel() {
    if (progress == 100) return "Selesai";
    if (progress > 0) return "Proses";
    return "Terkunci";
  }

  @override
  Widget build(BuildContext context) {
    final mainColor = getMainColor();

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: mainColor.withOpacity(0.2),
        onTap: () {
          if (progress > 0) {
            Get.toNamed(AppRoutes.DETAIL_PROJECT);
          }
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          constraints: const BoxConstraints(minHeight: 110, maxHeight: 130),
          decoration: BoxDecoration(
            color: getCardColor(), // <<< WARNA CARD BARU
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: progress <= 0
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color.fromARGB(255, 46, 46, 46),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Tahap ini masih terkunci. Selesaikan dahulu tahap sebelumnya.",
                              style: const TextStyle(
                                fontSize: 10,
                                color: Color.fromARGB(255, 85, 85, 85),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        getStatusIcon(),
                        color: Color.fromARGB(255, 85, 85, 85),
                        size: 40,
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subtitle,
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          Icon(getStatusIcon(), color: mainColor, size: 32),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress / 100,
                          color: mainColor,
                          backgroundColor: Colors.white.withOpacity(0.4),
                          minHeight: 6,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            getStatusLabel(),
                            style: TextStyle(
                              fontSize: 9,
                              color: mainColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "$progress%",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 9,
                              color: mainColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
