import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'quiz_history_event.freezed.dart';

abstract class QuizHistoryEvent extends BaseBlocEvent {
  const QuizHistoryEvent();
}

@freezed
sealed class QuizHistoryPageInitiated extends QuizHistoryEvent with _$QuizHistoryPageInitiated {
  const QuizHistoryPageInitiated._();
  const factory QuizHistoryPageInitiated() = _QuizHistoryPageInitiated;
}

@freezed
sealed class QuizHistoryOverviewChanged extends QuizHistoryEvent with _$QuizHistoryOverviewChanged {
  const QuizHistoryOverviewChanged._();
  const factory QuizHistoryOverviewChanged({
    required QuizOverview overview,
  }) = _QuizHistoryOverviewChanged;
}
