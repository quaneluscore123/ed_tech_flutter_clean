import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizLegend extends StatelessWidget {
  const QuizLegend({required this.color, required this.text, super.key});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: Dimens.d12.responsive(),
          height: Dimens.d12.responsive(),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(Dimens.d3.responsive()),
          ),
        ),
        AppSpacing.horizontal(Dimens.d6.responsive()),
        Text(
          text,
          style: AppTextStyles.study(
            size: Dimens.d13.responsive(),
            color: AppColors.current.studyMuted,
          ),
        ),
      ],
    );
  }
}
