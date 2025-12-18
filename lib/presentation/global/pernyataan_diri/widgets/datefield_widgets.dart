import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/core/utils/theme/app_text_styles.dart';

class DateFieldWidget extends StatelessWidget {
  final String label;
  final DateTime? value;
  final VoidCallback onTap;
  final bool enabled; // <--- tambahan

  const DateFieldWidget({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.enabled = true, // default tetap aktif
  });

  @override
  Widget build(BuildContext context) {
    final bool hasValue = value != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),

        GestureDetector(
          onTap: enabled ? onTap : null,
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: enabled
                  ? Colors.white
                  : Colors.grey.shade200, // <--- warna disable
              border: Border.all(
                color: enabled
                    ? AppColors.textSecondary.withOpacity(0.3)
                    : Colors.grey.shade300, // <--- border abu2
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8),
            ),

            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                hasValue
                    ? "${value!.day}-${value!.month}-${value!.year}"
                    : "Select Date",
                style: TextStyle(
                  fontSize: 14,
                  color: enabled
                      ? (hasValue
                          ? AppColors.textPrimary
                          : AppColors.textSecondary.withOpacity(0.6))
                      : Colors.grey, // <--- warna teks disabled
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}