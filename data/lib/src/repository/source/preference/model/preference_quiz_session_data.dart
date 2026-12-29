import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../data.dart';

part 'preference_quiz_session_data.freezed.dart';
part 'preference_quiz_session_data.g.dart';

@freezed
sealed class PreferenceQuizSessionData with _$PreferenceQuizSessionData {
  const PreferenceQuizSessionData._();
  const factory PreferenceQuizSessionData({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'attempt_number') required int attemptNumber,
    @JsonKey(name: 'questions') required List<PreferenceQuizQuestionData> questions,
    @JsonKey(name: 'answers') required List<int?> answers,
    @JsonKey(name: 'flagged_indexes') required List<int> flaggedIndexes,
    @JsonKey(name: 'current_index') required int currentIndex,
    @JsonKey(name: 'started_at') required DateTime startedAt,
    @JsonKey(name: 'expires_at') required DateTime expiresAt,
  }) = _PreferenceQuizSessionData;

  factory PreferenceQuizSessionData.fromJson(Map<String, dynamic> json) =>
      _$PreferenceQuizSessionDataFromJson(json);
}
