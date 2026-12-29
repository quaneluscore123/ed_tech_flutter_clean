import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizStatCard extends StatelessWidget {
  const QuizStatCard({
    required this.value,
    required this.label,
    required this.color,
    required this.backgroundColor,
    super.key,
  });

  final int value;
  final String label;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Dimens.d85.responsive(),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$value',
            style: AppTextStyles.study(
              size: Dimens.d24.responsive(),
              weight: FontWeight.w700,
              color: color,
            ),
          ),
          AppSpacing.vertical(Dimens.d5.responsive()),
          Text(
            label,
            style: AppTextStyles.study(
              size: Dimens.d13.responsive(),
              weight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
