import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared/shared.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockQuizApiService extends Mock implements QuizApiService {}

class MockQuizPreferences extends Mock implements QuizPreferences {}

void main() {
  final apiService = MockQuizApiService();

  Future<QuizRepositoryImpl> createRepository() async => QuizRepositoryImpl(
        apiService,
        QuizPreferences(await SharedPreferences.getInstance()),
        ApiQuizQuestionDataMapper(),
        PreferenceQuizDataMapper(),
      );

  ApiQuizResponseData response({int code = 0, int count = 10, String wrong = 'C%2B%2B'}) =>
      ApiQuizResponseData(
        responseCode: code,
        results: List.generate(
          count,
          (index) => ApiQuizQuestionData(
            question: 'What%20is%20%22$index%22%3F',
            correctAnswer: 'A%26B',
            incorrectAnswers: [wrong, 'Go', '100%25'],
          ),
        ),
      );

  final session = QuizSession(
    id: 'session',
    attemptNumber: 1,
    questions: const [
      QuizQuestion(id: '1', content: 'Q', options: ['a', 'b', 'c', 'd'], correctIndex: 1),
    ],
    answers: const [null],
    flaggedIndexes: const [0],
    startedAt: DateTime(2026, 1, 1, 8),
    expiresAt: DateTime(2026, 1, 1, 8, 10),
  );
  final attempt = QuizAttempt(
    sessionId: session.id,
    number: 1,
    questions: session.questions,
    answers: const [1],
    startedAt: session.startedAt,
    submittedAt: session.expiresAt,
  );

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('decodes questions and keeps the correct answer after shuffling', () async {
    when(apiService.getQuestions).thenAnswer((_) async => response());
    final questions = await (await createRepository()).getQuestions();

    expect(questions, hasLength(10));
    expect(questions.map((question) => question.id).toSet(), hasLength(10));
    expect(questions.first.content, 'What is "0"?');
    for (final question in questions) {
      expect(question.options, unorderedEquals(['A&B', 'C++', 'Go', '100%']));
      expect(question.options[question.correctIndex], 'A&B');
    }
  });

  test('throws a rate limit exception when the response code is 5', () async {
    when(apiService.getQuestions).thenAnswer((_) async => response(code: 5, count: 0));
    final repository = await createRepository();

    await expectLater(
      repository.getQuestions(),
      throwsA(isA<RemoteException>().having(
        (e) => e.httpErrorCode,
        'httpErrorCode',
        QuizConstants.rateLimitHttpCode,
      )),
    );
  });

  test('rejects incomplete or invalid quizzes', () async {
    final repository = await createRepository();
    for (final invalid in [response(code: 1), response(count: 9), response(wrong: 'Go')]) {
      when(apiService.getQuestions).thenAnswer((_) async => invalid);
      await expectLater(repository.getQuestions(), throwsA(isA<RemoteException>()));
    }
  });

  test('restores the session after a restart', () async {
    final repository = await createRepository();
    await repository.startSession(session);
    final updatedSession = session.copyWith(answers: [2]);
    await repository.saveSession(updatedSession);

    expect((await createRepository()).overview.session, updatedSession);
  });

  test('creates only one attempt for a session', () async {
    final repository = await createRepository();
    await repository.startSession(session);
    await Future.wait([repository.finishSession(attempt), repository.finishSession(attempt)]);
    await repository.saveSession(session);

    final restored = (await createRepository()).overview;
    expect(restored.attempts, [attempt]);
    expect(restored.session, isNull);
  });

  group('when the storage rejects a write', () {
    final preferences = MockQuizPreferences();
    final sessionData = PreferenceQuizDataMapper().mapToSessionData(session);

    setUpAll(() => registerFallbackValue(sessionData));

    setUp(() {
      reset(preferences);
      when(() => preferences.session).thenReturn(sessionData);
      when(() => preferences.attempts).thenReturn([]);
      when(() => preferences.saveAttempts(any())).thenAnswer((_) async => false);
      when(() => preferences.saveSession(any())).thenAnswer((_) async => false);
      when(preferences.clearSession).thenAnswer((_) async => true);
    });

    QuizRepositoryImpl createRejectedRepository() => QuizRepositoryImpl(
          apiService,
          preferences,
          ApiQuizQuestionDataMapper(),
          PreferenceQuizDataMapper(),
        );

    test('keeps the session until the attempt is stored', () async {
      final repository = createRejectedRepository();

      await expectLater(repository.finishSession(attempt), throwsA(isA<AppUncaughtException>()));
      expect(repository.overview, QuizOverview(session: session));
      verifyNever(preferences.clearSession);

      when(() => preferences.saveAttempts(any())).thenAnswer((_) async => true);
      await repository.finishSession(attempt);
      expect(repository.overview, QuizOverview(attempts: [attempt]));
      verify(preferences.clearSession).called(1);
    });

    test('reports an answer that was not stored', () async {
      final repository = createRejectedRepository();
      final updatedSession = session.copyWith(answers: [2]);

      await expectLater(
        repository.saveSession(updatedSession),
        throwsA(isA<AppUncaughtException>()),
      );
      expect(repository.overview.session, updatedSession);
    });
  });

  test('ignores a stored session that was already submitted', () async {
    final repository = await createRepository();
    await repository.startSession(session);
    await repository.finishSession(attempt);
    await QuizPreferences(await SharedPreferences.getInstance())
        .saveSession(PreferenceQuizDataMapper().mapToSessionData(session));

    expect((await createRepository()).overview.session, isNull);
  });

  test('starts without a session when the stored one is unreadable', () async {
    for (final stored in ['not json', '[]', '{"id":1}']) {
      SharedPreferences.setMockInitialValues({SharedPreferenceKeys.quizSession: stored});

      expect((await createRepository()).overview, const QuizOverview());
    }
  });

  test('skips unreadable attempts and keeps the others', () async {
    await (await createRepository()).finishSession(attempt);
    final preferences = await SharedPreferences.getInstance();
    final stored = preferences.getStringList(SharedPreferenceKeys.quizAttempts)!;
    await preferences.setStringList(
      SharedPreferenceKeys.quizAttempts,
      ['not json', ...stored, '{"number":2}'],
    );

    expect((await createRepository()).overview.attempts, [attempt]);
  });
}
