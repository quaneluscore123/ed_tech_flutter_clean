import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';
import '../../bloc/quiz_review/quiz_review.dart';

class QuizReviewBody extends StatelessWidget {
  const QuizReviewBody({
    required this.attempt,
    required this.filter,
    required this.position,
    required this.onFilterSelected,
    required this.onPreviousPressed,
    required this.onNextPressed,
    super.key,
  });

  final QuizAttempt attempt;
  final QuizReviewFilter filter;
  final int position;
  final ValueChanged<QuizReviewFilter> onFilterSelected;
  final VoidCallback onPreviousPressed;
  final VoidCallback onNextPressed;

  @override
  Widget build(BuildContext context) {
    final indexes = filter.indexesOf(attempt);
    final questionIndex = indexes.elementAtOrNull(position);

    return AppPageBody(
      key: ValueKey(questionIndex),
      bottom: QuizNavigationButtons(
        previousText: S.current.previousQuestion,
        nextText: switch (filter) {
          QuizReviewFilter.all => S.current.nextQuestion,
          QuizReviewFilter.wrong => S.current.nextWrongQuestion,
          QuizReviewFilter.blank => S.current.nextBlankQuestion,
        },
        onPreviousPressed: position == 0 ? null : onPreviousPressed,
        onNextPressed: position >= indexes.length - 1 ? null : onNextPressed,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSpacing.vertical(Dimens.d9.responsive()),
          QuizReviewFilters(
            attempt: attempt,
            selectedFilter: filter,
            onSelected: onFilterSelected,
          ),
          AppSpacing.vertical(Dimens.d36.responsive()),
          if (questionIndex == null)
            AppMessageCard(text: S.current.emptyFilter)
          else ...[
            QuizReviewQuestionHeader(attempt: attempt, questionIndex: questionIndex),
            AppSpacing.vertical(Dimens.d17.responsive()),
            QuizQuestionView(
              question: attempt.questions[questionIndex],
              statusOf: (index) => _statusOf(questionIndex, index),
            ),
            AppSpacing.vertical(Dimens.d32.responsive()),
            QuizReviewLegend(attempt: attempt, questionIndex: questionIndex),
          ],
        ],
      ),
    );
  }

  QuizOptionStatus _statusOf(int questionIndex, int optionIndex) {
    if (optionIndex == attempt.questions[questionIndex].correctIndex) {
      return QuizOptionStatus.correct;
    }

    return optionIndex == attempt.answers[questionIndex]
        ? QuizOptionStatus.wrong
        : QuizOptionStatus.idle;
  }
}
