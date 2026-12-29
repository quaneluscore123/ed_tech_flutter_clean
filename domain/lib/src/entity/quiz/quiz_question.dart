import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_question.freezed.dart';

@freezed
sealed class QuizQuestion with _$QuizQuestion {
  const factory QuizQuestion({
    @Default('') String id,
    @Default('') String content,
    @Default(<String>[]) List<String> options,
    @Default(0) int correctIndex,
  }) = _QuizQuestion;
}
