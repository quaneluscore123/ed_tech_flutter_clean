import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizPracticeSummary extends StatelessWidget {
  const QuizPracticeSummary({
    required this.attempt,
    required this.correctCount,
    required this.total,
    super.key,
  });

  final QuizAttempt attempt;
  final int correctCount;
  final int total;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Padding(
      padding: EdgeInsets.only(top: Dimens.d10.responsive()),
      child: AppCard(
        padding: EdgeInsets.symmetric(
          horizontal: Dimens.d18.responsive(),
          vertical: Dimens.d32.responsive(),
        ),
        child: Column(
          children: [
            Text(
              S.current.practiceFinished,
              textAlign: TextAlign.center,
              style: AppTextStyles.study(
                size: Dimens.d20.responsive(),
                weight: FontWeight.w700,
              ),
            ),
            AppSpacing.vertical(Dimens.d18.responsive()),
            Text(
              '$correctCount/$total',
              style: AppTextStyles.study(
                size: Dimens.d44.responsive(),
                weight: FontWeight.w700,
                color: colors.studyPrimary,
              ),
            ),
            AppSpacing.vertical(Dimens.d6.responsive()),
            Text(
              S.current.practiceCorrectSummary,
              textAlign: TextAlign.center,
              style: AppTextStyles.study(size: Dimens.d15.responsive()),
            ),
            AppSpacing.vertical(Dimens.d18.responsive()),
            Text(
              S.current.originalScoreKept(attempt.correctCount, attempt.total),
              textAlign: TextAlign.center,
              style: AppTextStyles.study(
                size: Dimens.d14.responsive(),
                color: colors.studyMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
