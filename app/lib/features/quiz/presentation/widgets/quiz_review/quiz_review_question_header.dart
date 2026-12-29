import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizReviewQuestionHeader extends StatelessWidget {
  const QuizReviewQuestionHeader({required this.attempt, required this.questionIndex, super.key});

  final QuizAttempt attempt;
  final int questionIndex;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final status = attempt.statusAt(questionIndex);

    return Row(
      children: [
        Expanded(
          child: Text(
            S.current.questionOfTotal(questionIndex + 1, attempt.total),
            style: AppTextStyles.study(
              size: Dimens.d18.responsive(),
              weight: FontWeight.w700,
            ),
          ),
        ),
        AppPill(
          text: switch (status) {
            QuizAnswerStatus.correct => S.current.answeredCorrectly,
            QuizAnswerStatus.wrong => S.current.answeredWrongly,
            QuizAnswerStatus.blank => S.current.skipped,
          },
          minWidth: Dimens.d106.responsive(),
          backgroundColor: switch (status) {
            QuizAnswerStatus.correct => colors.studySuccessSoft,
            QuizAnswerStatus.wrong => colors.studyDangerSoft,
            QuizAnswerStatus.blank => colors.studyDisabled,
          },
          textColor: switch (status) {
            QuizAnswerStatus.correct => colors.studySuccess,
            QuizAnswerStatus.wrong => colors.studyDanger,
            QuizAnswerStatus.blank => colors.studyMuted,
          },
        ),
      ],
    );
  }
}
