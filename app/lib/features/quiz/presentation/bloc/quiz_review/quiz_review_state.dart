import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'quiz_review_state.freezed.dart';

enum QuizReviewFilter {
  all,
  wrong,
  blank;

  List<int> indexesOf(QuizAttempt attempt) => switch (this) {
        QuizReviewFilter.all => List.generate(attempt.total, (index) => index),
        QuizReviewFilter.wrong => attempt.indexesOf(QuizAnswerStatus.wrong),
        QuizReviewFilter.blank => attempt.indexesOf(QuizAnswerStatus.blank),
      };
}

@freezed
sealed class QuizReviewState extends BaseBlocState with _$QuizReviewState {
  const QuizReviewState._();
  const factory QuizReviewState({
    QuizAttempt? attempt,
    @Default(QuizReviewFilter.all) QuizReviewFilter filter,
    @Default(0) int position,
  }) = _QuizReviewState;
}
