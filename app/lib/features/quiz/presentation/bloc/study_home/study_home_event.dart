import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'study_home_event.freezed.dart';

abstract class StudyHomeEvent extends BaseBlocEvent {
  const StudyHomeEvent();
}

@freezed
sealed class StudyHomePageInitiated extends StudyHomeEvent with _$StudyHomePageInitiated {
  const StudyHomePageInitiated._();
  const factory StudyHomePageInitiated() = _StudyHomePageInitiated;
}

@freezed
sealed class StudyHomeOverviewChanged extends StudyHomeEvent with _$StudyHomeOverviewChanged {
  const StudyHomeOverviewChanged._();
  const factory StudyHomeOverviewChanged({
    required QuizOverview overview,
  }) = _StudyHomeOverviewChanged;
}

@freezed
sealed class StudyHomeTicked extends StudyHomeEvent with _$StudyHomeTicked {
  const StudyHomeTicked._();
  const factory StudyHomeTicked() = _StudyHomeTicked;
}

@freezed
sealed class StudyHomePrimaryButtonPressed extends StudyHomeEvent
    with _$StudyHomePrimaryButtonPressed {
  const StudyHomePrimaryButtonPressed._();
  const factory StudyHomePrimaryButtonPressed() = _StudyHomePrimaryButtonPressed;
}

@freezed
sealed class StudyHomeSessionExpired extends StudyHomeEvent with _$StudyHomeSessionExpired {
  const StudyHomeSessionExpired._();
  const factory StudyHomeSessionExpired() = _StudyHomeSessionExpired;
}
