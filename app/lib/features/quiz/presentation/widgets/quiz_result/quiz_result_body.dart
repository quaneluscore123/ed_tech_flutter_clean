import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizResultBody extends StatelessWidget {
  const QuizResultBody({
    required this.attempt,
    required this.onReviewPressed,
    required this.onPracticePressed,
    required this.onQuestionPressed,
    super.key,
  });

  final QuizAttempt attempt;
  final VoidCallback onReviewPressed;
  final VoidCallback onPracticePressed;
  final ValueChanged<int> onQuestionPressed;

  @override
  Widget build(BuildContext context) {
    return AppPageBody(
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            text: S.current.reviewQuiz,
            type: AppButtonType.soft,
            onPressed: onReviewPressed,
          ),
          if (attempt.incorrectIndexes.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: Dimens.d15.responsive()),
              child: AppButton(
                text: S.current.practiceIncorrect(attempt.incorrectIndexes.length),
                onPressed: onPracticePressed,
              ),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSpacing.vertical(Dimens.d7.responsive()),
          QuizResultHero(attempt: attempt),
          AppSpacing.vertical(Dimens.d19.responsive()),
          QuizResultStats(attempt: attempt),
          AppSpacing.vertical(Dimens.d24.responsive()),
          AppSectionTitle(text: S.current.questionDetails),
          AppSpacing.vertical(Dimens.d14.responsive()),
          QuizQuestionGrid(
            itemCount: attempt.total,
            itemBuilder: (context, index) => QuizResultCell(
              number: index + 1,
              status: attempt.statusAt(index),
              onPressed: () => onQuestionPressed(index),
            ),
          ),
          AppSpacing.vertical(Dimens.d23.responsive()),
          Center(
            child: Text(
              S.current.selectToReview,
              textAlign: TextAlign.center,
              style: AppTextStyles.study(
                size: Dimens.d14.responsive(),
                color: AppColors.current.studyMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
