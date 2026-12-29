import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'quiz_event.freezed.dart';

abstract class QuizEvent extends BaseBlocEvent {
  const QuizEvent();
}

@freezed
sealed class QuizPageInitiated extends QuizEvent with _$QuizPageInitiated {
  const QuizPageInitiated._();
  const factory QuizPageInitiated({
    required QuizSession session,
  }) = _QuizPageInitiated;
}

@freezed
sealed class QuizTicked extends QuizEvent with _$QuizTicked {
  const QuizTicked._();
  const factory QuizTicked() = _QuizTicked;
}

@freezed
sealed class QuizOptionSelected extends QuizEvent with _$QuizOptionSelected {
  const QuizOptionSelected._();
  const factory QuizOptionSelected({
    required int index,
  }) = _QuizOptionSelected;
}

@freezed
sealed class QuizAnswerCleared extends QuizEvent with _$QuizAnswerCleared {
  const QuizAnswerCleared._();
  const factory QuizAnswerCleared() = _QuizAnswerCleared;
}

@freezed
sealed class QuizFlagToggled extends QuizEvent with _$QuizFlagToggled {
  const QuizFlagToggled._();
  const factory QuizFlagToggled() = _QuizFlagToggled;
}

@freezed
sealed class QuizQuestionOpened extends QuizEvent with _$QuizQuestionOpened {
  const QuizQuestionOpened._();
  const factory QuizQuestionOpened({
    required int index,
  }) = _QuizQuestionOpened;
}

@freezed
sealed class QuizSubmitted extends QuizEvent with _$QuizSubmitted {
  const QuizSubmitted._();
  const factory QuizSubmitted() = _QuizSubmitted;
}
