import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'quiz_practice_event.freezed.dart';

abstract class QuizPracticeEvent extends BaseBlocEvent {
  const QuizPracticeEvent();
}

@freezed
sealed class QuizPracticePageInitiated extends QuizPracticeEvent with _$QuizPracticePageInitiated {
  const QuizPracticePageInitiated._();
  const factory QuizPracticePageInitiated({
    required QuizAttempt attempt,
  }) = _QuizPracticePageInitiated;
}

@freezed
sealed class QuizPracticeOptionSelected extends QuizPracticeEvent
    with _$QuizPracticeOptionSelected {
  const QuizPracticeOptionSelected._();
  const factory QuizPracticeOptionSelected({
    required int index,
  }) = _QuizPracticeOptionSelected;
}

@freezed
sealed class QuizPracticeNextPressed extends QuizPracticeEvent with _$QuizPracticeNextPressed {
  const QuizPracticeNextPressed._();
  const factory QuizPracticeNextPressed() = _QuizPracticeNextPressed;
}
