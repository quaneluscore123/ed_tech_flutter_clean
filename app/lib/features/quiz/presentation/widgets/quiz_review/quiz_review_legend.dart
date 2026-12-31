import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizReviewLegend extends StatelessWidget {
  const QuizReviewLegend({required this.attempt, required this.questionIndex, super.key});

  final QuizAttempt attempt;
  final int questionIndex;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final answer = attempt.answers[questionIndex];
    final isWrong = attempt.statusAt(questionIndex) == QuizAnswerStatus.wrong;

    return AppMargin(
      left: Dimens.d14.responsive(),
      child: Row(
        children: [
          if (answer != null && isWrong)
            Expanded(
              child: AppLegend(
                color: colors.danger,
                text: S.current.youSelected(QuizFormat.letter(answer)),
              ),
            ),
          Expanded(
            child: AppLegend(
              color: colors.success,
              text: S.current.correctAnswerIs(
                QuizFormat.letter(attempt.questions[questionIndex].correctIndex),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
