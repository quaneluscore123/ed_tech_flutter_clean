import 'package:freezed_annotation/freezed_annotation.dart';

part 'preference_quiz_question_data.freezed.dart';
part 'preference_quiz_question_data.g.dart';

@freezed
sealed class PreferenceQuizQuestionData with _$PreferenceQuizQuestionData {
  const PreferenceQuizQuestionData._();
  const factory PreferenceQuizQuestionData({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'content') required String content,
    @JsonKey(name: 'options') required List<String> options,
    @JsonKey(name: 'correct_index') required int correctIndex,
  }) = _PreferenceQuizQuestionData;

  factory PreferenceQuizQuestionData.fromJson(Map<String, dynamic> json) =>
      _$PreferenceQuizQuestionDataFromJson(json);
}
