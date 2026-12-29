import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';
import 'quiz_review_state.dart';

part 'quiz_review_event.freezed.dart';

abstract class QuizReviewEvent extends BaseBlocEvent {
  const QuizReviewEvent();
}

@freezed
sealed class QuizReviewPageInitiated extends QuizReviewEvent with _$QuizReviewPageInitiated {
  const QuizReviewPageInitiated._();
  const factory QuizReviewPageInitiated({
    required QuizAttempt attempt,
    required int? initialIndex,
  }) = _QuizReviewPageInitiated;
}

@freezed
sealed class QuizReviewFilterSelected extends QuizReviewEvent with _$QuizReviewFilterSelected {
  const QuizReviewFilterSelected._();
  const factory QuizReviewFilterSelected({
    required QuizReviewFilter filter,
  }) = _QuizReviewFilterSelected;
}

@freezed
sealed class QuizReviewPreviousPressed extends QuizReviewEvent with _$QuizReviewPreviousPressed {
  const QuizReviewPreviousPressed._();
  const factory QuizReviewPreviousPressed() = _QuizReviewPreviousPressed;
}

@freezed
sealed class QuizReviewNextPressed extends QuizReviewEvent with _$QuizReviewNextPressed {
  const QuizReviewNextPressed._();
  const factory QuizReviewNextPressed() = _QuizReviewNextPressed;
}
