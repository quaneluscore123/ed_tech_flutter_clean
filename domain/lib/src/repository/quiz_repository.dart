import '../../domain.dart';

abstract class QuizRepository {
  QuizOverview get overview;

  Stream<QuizOverview> get overviewStream;

  Future<List<QuizQuestion>> getQuestions();

  Future<void> startSession(QuizSession session);

  Future<void> saveSession(QuizSession session);

  Future<void> finishSession(QuizAttempt attempt);
}
