import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain.dart';

part 'quiz_session.freezed.dart';

@freezed
sealed class QuizSession with _$QuizSession {
  const QuizSession._();

  const factory QuizSession({
    required String id,
    required int attemptNumber,
    required List<QuizQuestion> questions,
    required List<int?> answers,
    required DateTime startedAt,
    required DateTime expiresAt,
    @Default(<int>[]) List<int> flaggedIndexes,
    @Default(0) int currentIndex,
  }) = _QuizSession;

  int get answeredCount => answers.where((answer) => answer != null).length;

  int get blankCount => answers.length - answeredCount;

  List<int> get blankIndexes => [
        for (var i = 0; i < answers.length; i++)
          if (answers[i] == null) i,
      ];

  QuizQuestion get currentQuestion => questions[currentIndex];

  int? get currentAnswer => answers[currentIndex];

  bool get isCurrentFlagged => flaggedIndexes.contains(currentIndex);

  bool get isFirstQuestion => currentIndex == 0;

  bool get isLastQuestion => currentIndex == questions.length - 1;

  int remainingSecondsAt(DateTime time) {
    final milliseconds = expiresAt.difference(time).inMilliseconds;

    return milliseconds <= 0 ? 0 : (milliseconds / Duration.millisecondsPerSecond).ceil();
  }
}
