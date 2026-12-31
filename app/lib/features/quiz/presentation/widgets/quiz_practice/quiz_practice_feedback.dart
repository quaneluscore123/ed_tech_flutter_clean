import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizPracticeFeedback extends StatelessWidget {
  const QuizPracticeFeedback({
    required this.attempt,
    required this.correctIndex,
    required this.isCorrect,
    super.key,
  });

  final QuizAttempt attempt;
  final int correctIndex;
  final bool isCorrect;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final color = isCorrect ? colors.success : colors.danger;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Dimens.d18.responsive(),
        vertical: Dimens.d10.responsive(),
      ),
      decoration: BoxDecoration(
        color: isCorrect ? colors.successSoft : colors.dangerSoft,
        borderRadius: BorderRadius.circular(Dimens.d14.responsive()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppMargin(
            bottom: Dimens.d4.responsive(),
            child: Text(
              isCorrect
                  ? S.current.exactly
                  : '${S.current.notCorrect} · '
                      '${S.current.correctAnswerIs(QuizFormat.letter(correctIndex))}',
              style: AppTextStyles.base(
                size: Dimens.d16.responsive(),
                weight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
          Text(
            S.current.originalScoreKept(attempt.correctCount, attempt.total),
            style: AppTextStyles.base(size: Dimens.d14.responsive(), color: color),
          ),
        ],
      ),
    );
  }
}
