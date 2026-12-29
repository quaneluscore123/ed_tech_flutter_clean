import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'quiz_practice_state.freezed.dart';

@freezed
sealed class QuizPracticeState extends BaseBlocState with _$QuizPracticeState {
  const QuizPracticeState._();
  const factory QuizPracticeState({
    QuizAttempt? attempt,
    @Default(0) int position,
    int? selectedIndex,
    @Default(0) int correctCount,
    @Default(false) bool isFinished,
  }) = _QuizPracticeState;

  List<int> get indexes => attempt?.incorrectIndexes ?? const [];

  bool get isLastQuestion => position >= indexes.length - 1;
}
