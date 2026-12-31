import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizPracticeProgress extends StatelessWidget {
  const QuizPracticeProgress({required this.position, required this.total, super.key});

  final int position;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppMargin(
          bottom: Dimens.d12.responsive(),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  S.current.questionOfTotal(position + 1, total),
                  style: AppTextStyles.base(
                    size: Dimens.d15.responsive(),
                    weight: FontWeight.w700,
                    color: AppColors.current.textMuted,
                  ),
                ),
              ),
              Text(
                S.current.noTimeLimit,
                style: AppTextStyles.base(
                  size: Dimens.d14.responsive(),
                  color: AppColors.current.primary,
                ),
              ),
            ],
          ),
        ),
        AppSegmentedProgress(
          segments: List.generate(total, (index) => index <= position),
        ),
      ],
    );
  }
}
