import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'quiz_state.freezed.dart';

@freezed
sealed class QuizState extends BaseBlocState with _$QuizState {
  const QuizState._();
  const factory QuizState({
    QuizSession? session,
    @Default(0) int remainingSeconds,
    @Default(false) bool isSubmitting,
  }) = _QuizState;

  bool get isLowTime => remainingSeconds <= QuizConstants.lowTimeThresholdInSeconds;
}
