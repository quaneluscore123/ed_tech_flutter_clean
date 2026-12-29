import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'quiz_result_state.freezed.dart';

@freezed
sealed class QuizResultState extends BaseBlocState with _$QuizResultState {
  const QuizResultState._();
  const factory QuizResultState({
    QuizAttempt? attempt,
  }) = _QuizResultState;
}
