import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'quiz_history_state.freezed.dart';

@freezed
sealed class QuizHistoryState extends BaseBlocState with _$QuizHistoryState {
  const QuizHistoryState._();
  const factory QuizHistoryState({
    @Default(<QuizAttempt>[]) List<QuizAttempt> attempts,
  }) = _QuizHistoryState;
}
