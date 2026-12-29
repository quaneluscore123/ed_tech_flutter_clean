import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'quiz_result_event.freezed.dart';

abstract class QuizResultEvent extends BaseBlocEvent {
  const QuizResultEvent();
}

@freezed
sealed class QuizResultPageInitiated extends QuizResultEvent with _$QuizResultPageInitiated {
  const QuizResultPageInitiated._();
  const factory QuizResultPageInitiated({
    required QuizAttempt attempt,
    required bool isTimeUp,
  }) = _QuizResultPageInitiated;
}
