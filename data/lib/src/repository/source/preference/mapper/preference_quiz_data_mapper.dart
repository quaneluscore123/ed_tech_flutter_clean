import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';

@Injectable()
class PreferenceQuizDataMapper {
  QuizSession mapToSession(PreferenceQuizSessionData data) {
    return QuizSession(
      id: data.id,
      attemptNumber: data.attemptNumber,
      questions: data.questions.map(_mapToQuestion).toList(),
      answers: data.answers,
      flaggedIndexes: data.flaggedIndexes,
      currentIndex: data.currentIndex,
      startedAt: data.startedAt,
      expiresAt: data.expiresAt,
    );
  }

  PreferenceQuizSessionData mapToSessionData(QuizSession session) {
    return PreferenceQuizSessionData(
      id: session.id,
      attemptNumber: session.attemptNumber,
      questions: session.questions.map(_mapToQuestionData).toList(),
      answers: session.answers,
      flaggedIndexes: session.flaggedIndexes,
      currentIndex: session.currentIndex,
      startedAt: session.startedAt,
      expiresAt: session.expiresAt,
    );
  }

  QuizAttempt mapToAttempt(PreferenceQuizAttemptData data) {
    return QuizAttempt(
      sessionId: data.sessionId,
      number: data.number,
      questions: data.questions.map(_mapToQuestion).toList(),
      answers: data.answers,
      startedAt: data.startedAt,
      submittedAt: data.submittedAt,
    );
  }

  PreferenceQuizAttemptData mapToAttemptData(QuizAttempt attempt) {
    return PreferenceQuizAttemptData(
      sessionId: attempt.sessionId,
      number: attempt.number,
      questions: attempt.questions.map(_mapToQuestionData).toList(),
      answers: attempt.answers,
      startedAt: attempt.startedAt,
      submittedAt: attempt.submittedAt,
    );
  }

  QuizQuestion _mapToQuestion(PreferenceQuizQuestionData data) {
    return QuizQuestion(
      id: data.id,
      content: data.content,
      options: data.options,
      correctIndex: data.correctIndex,
    );
  }

  PreferenceQuizQuestionData _mapToQuestionData(QuizQuestion question) {
    return PreferenceQuizQuestionData(
      id: question.id,
      content: question.content,
      options: question.options,
      correctIndex: question.correctIndex,
    );
  }
}
