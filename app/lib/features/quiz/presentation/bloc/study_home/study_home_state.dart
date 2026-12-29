import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'study_home_state.freezed.dart';

enum StudyHomeLoadError { none, tooManyRequests, connection }

@freezed
sealed class StudyHomeState extends BaseBlocState with _$StudyHomeState {
  const StudyHomeState._();
  const factory StudyHomeState({
    @Default(QuizOverview()) QuizOverview overview,
    @Default(0) int remainingSeconds,
    @Default(false) bool isStarting,
    @Default(StudyHomeLoadError.none) StudyHomeLoadError loadError,
    DateTime? retryAt,
    @Default(0) int retrySeconds,
  }) = _StudyHomeState;

  bool get isPrimaryButtonEnabled => !isStarting && retrySeconds == 0;
}
