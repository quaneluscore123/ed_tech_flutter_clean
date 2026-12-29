import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_quiz_question_data.freezed.dart';
part 'api_quiz_question_data.g.dart';

@freezed
sealed class ApiQuizQuestionData with _$ApiQuizQuestionData {
  const ApiQuizQuestionData._();
  const factory ApiQuizQuestionData({
    @JsonKey(name: 'question') String? question,
    @JsonKey(name: 'correct_answer') String? correctAnswer,
    @JsonKey(name: 'incorrect_answers') List<String>? incorrectAnswers,
  }) = _ApiQuizQuestionData;

  factory ApiQuizQuestionData.fromJson(Map<String, dynamic> json) =>
      _$ApiQuizQuestionDataFromJson(json);
}
