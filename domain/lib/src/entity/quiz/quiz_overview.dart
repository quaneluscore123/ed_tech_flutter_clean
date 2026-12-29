import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain.dart';

part 'quiz_overview.freezed.dart';

@freezed
sealed class QuizOverview with _$QuizOverview {
  const factory QuizOverview({
    QuizSession? session,
    @Default(<QuizAttempt>[]) List<QuizAttempt> attempts,
  }) = _QuizOverview;
}
