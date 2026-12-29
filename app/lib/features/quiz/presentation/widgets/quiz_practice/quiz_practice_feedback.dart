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
    final color = isCorrect ? colors.studySuccess : colors.studyDanger;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Dimens.d18.responsive(),
        vertical: Dimens.d10.responsive(),
      ),
      decoration: BoxDecoration(
        color: isCorrect ? colors.studySuccessSoft : colors.studyDangerSoft,
        borderRadius: BorderRadius.circular(Dimens.d14.responsive()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isCorrect
                ? S.current.exactly
                : '${S.current.notCorrect} · '
                    '${S.current.correctAnswerIs(QuizFormat.letter(correctIndex))}',
            style: AppTextStyles.study(
              size: Dimens.d16.responsive(),
              weight: FontWeight.w700,
              color: color,
            ),
          ),
          AppSpacing.vertical(Dimens.d4.responsive()),
          Text(
            S.current.originalScoreKept(attempt.correctCount, attempt.total),
            style: AppTextStyles.study(size: Dimens.d14.responsive(), color: color),
          ),
        ],
      ),
    );
  }
}
