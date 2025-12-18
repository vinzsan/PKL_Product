import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/widgets/dashed_border_widgets.dart';

class UploadSectionWidget extends StatelessWidget {
  final VoidCallback onTap;

  const UploadSectionWidget({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center( // <-- POSISI TENGAH
      child: GestureDetector(
        onTap: onTap,
        child: CustomPaint(
          painter: DashedBorderPainter(
            color: Colors.grey.shade400,
            strokeWidth: 1,
            dash: 6,
            gap: 6,
          ),
          child: Container(
            width: 250,
            height: 150,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center, // <-- pastikan isi juga center
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    "assets/icon/icon_up.png",
                    width: 36,
                    height: 36,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 12),

                RichText(
                  text: TextSpan(
                    text: 'Click to Upload',
                    style: TextStyle(
                      color: Colors.purple[400],
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    children: [
                      TextSpan(
                        text: ' or drag and drop',
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontWeight: FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                Text(
                  '(Max. File size: 25 MB)',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}