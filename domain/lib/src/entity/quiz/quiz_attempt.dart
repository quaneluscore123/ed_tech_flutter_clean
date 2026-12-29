import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';

part 'quiz_attempt.freezed.dart';

enum QuizAnswerStatus { correct, wrong, blank }

@freezed
sealed class QuizAttempt with _$QuizAttempt {
  const QuizAttempt._();

  const factory QuizAttempt({
    required String sessionId,
    required int number,
    required List<QuizQuestion> questions,
    required List<int?> answers,
    required DateTime startedAt,
    required DateTime submittedAt,
  }) = _QuizAttempt;

  int get total => questions.length;

  int get correctCount => indexesOf(QuizAnswerStatus.correct).length;

  int get wrongCount => indexesOf(QuizAnswerStatus.wrong).length;

  int get blankCount => indexesOf(QuizAnswerStatus.blank).length;

  int get answeredCount => total - blankCount;

  bool get isPassed =>
      correctCount * QuizConstants.maxScore >= QuizConstants.passScore * total;

  int get durationInSeconds => submittedAt
      .difference(startedAt)
      .inSeconds
      .clamp(0, QuizConstants.quizDuration.inSeconds);

  List<int> get incorrectIndexes => [
        for (var i = 0; i < total; i++)
          if (statusAt(i) != QuizAnswerStatus.correct) i,
      ];

  QuizAnswerStatus statusAt(int index) {
    final answer = answers[index];
    if (answer == null) {
      return QuizAnswerStatus.blank;
    }

    return answer == questions[index].correctIndex
        ? QuizAnswerStatus.correct
        : QuizAnswerStatus.wrong;
  }

  List<int> indexesOf(QuizAnswerStatus status) => [
        for (var i = 0; i < total; i++)
          if (statusAt(i) == status) i,
      ];
}
