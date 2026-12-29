import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../bloc/quiz_review/quiz_review.dart';

class QuizReviewFilters extends StatelessWidget {
  const QuizReviewFilters({
    required this.attempt,
    required this.selectedFilter,
    required this.onSelected,
    super.key,
  });

  final QuizAttempt attempt;
  final QuizReviewFilter selectedFilter;
  final ValueChanged<QuizReviewFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Wrap(
      spacing: Dimens.d8.responsive(),
      runSpacing: Dimens.d8.responsive(),
      children: [
        for (final filter in QuizReviewFilter.values)
          AppPill(
            text: switch (filter) {
              QuizReviewFilter.all => S.current.filterAll(attempt.total),
              QuizReviewFilter.wrong => S.current.filterWrong(attempt.wrongCount),
              QuizReviewFilter.blank => S.current.filterBlank(attempt.blankCount),
            },
            minWidth: Dimens.d73.responsive(),
            backgroundColor: filter == selectedFilter ? colors.studyPrimary : colors.studySurface,
            textColor: filter == selectedFilter ? colors.studySurface : colors.studyMuted,
            onPressed: () => onSelected(filter),
          ),
      ],
    );
  }
}
