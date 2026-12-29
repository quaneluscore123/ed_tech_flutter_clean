import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../data.dart';

part 'preference_quiz_attempt_data.freezed.dart';
part 'preference_quiz_attempt_data.g.dart';

@freezed
sealed class PreferenceQuizAttemptData with _$PreferenceQuizAttemptData {
  const PreferenceQuizAttemptData._();
  const factory PreferenceQuizAttemptData({
    @JsonKey(name: 'session_id') required String sessionId,
    @JsonKey(name: 'number') required int number,
    @JsonKey(name: 'questions') required List<PreferenceQuizQuestionData> questions,
    @JsonKey(name: 'answers') required List<int?> answers,
    @JsonKey(name: 'started_at') required DateTime startedAt,
    @JsonKey(name: 'submitted_at') required DateTime submittedAt,
  }) = _PreferenceQuizAttemptData;

  factory PreferenceQuizAttemptData.fromJson(Map<String, dynamic> json) =>
      _$PreferenceQuizAttemptDataFromJson(json);
}
