import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';

class TimelineWidget extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final double lineLength;

  const TimelineWidget({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.lineLength = 60,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps * 2 - 1, (index) {
        if (index.isEven) {
          int stepIndex = index ~/ 2;

          bool isCompleted = stepIndex < currentStep;
          bool isCurrent = stepIndex == currentStep;

          return CircleAvatar(
            radius: 15,
            backgroundColor: Colors.white,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCurrent
                      ? AppColors.primary
                      : isCompleted
                          ? AppColors.primary
                          : Colors.grey,
                  width: 4,
                ),
                color: isCompleted ? AppColors.primary : Colors.white,
              ),
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 23)
                  : null,
            ),
          );
        } else {
          int leftStep = index ~/ 2;
          return SizedBox(
            width: lineLength,
            child: Container(
              height: 2,
              color: leftStep < currentStep ? AppColors.primary : Colors.grey,
            ),
          );
        }
      }),
    );
  }
}