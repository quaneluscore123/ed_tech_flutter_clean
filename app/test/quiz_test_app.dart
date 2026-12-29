import 'dart:async';

import 'package:app/app.dart' hide configureInjection;
import 'package:app/di/di.dart' as app_di;
import 'package:domain/domain.dart' hide configureInjection;
import 'package:domain/domain.dart' as domain show configureInjection;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared/shared.dart';

class MockRepository extends Mock implements Repository {}

class FakeQuizRepository implements QuizRepository {
  FakeQuizRepository(QuizOverview overview) : _subject = BehaviorSubject.seeded(overview);

  final BehaviorSubject<QuizOverview> _subject;
  AppException? loadException;
  int loadCount = 0;

  @override
  QuizOverview get overview => _subject.value;

  @override
  Stream<QuizOverview> get overviewStream => _subject.stream;

  @override
  Future<List<QuizQuestion>> getQuestions() async {
    loadCount++;
    final exception = loadException;
    if (exception != null) {
      throw exception;
    }

    return quizQuestions;
  }

  @override
  Future<void> startSession(QuizSession session) async =>
      _subject.add(overview.copyWith(session: session));

  @override
  Future<void> saveSession(QuizSession session) async =>
      _subject.add(overview.copyWith(session: session));

  @override
  Future<void> finishSession(QuizAttempt attempt) async =>
      _subject.add(QuizOverview(attempts: [attempt, ...overview.attempts]));
}

const quizQuestion = QuizQuestion(
  id: '4',
  content: 'Which protocol translates domain names into IP addresses?',
  options: ['HTTP', 'DHCP', 'DNS', 'FTP'],
  correctIndex: 2,
);

final quizQuestions = List.generate(
  QuizConstants.questionCount,
  (index) => quizQuestion.copyWith(id: '${index + 1}'),
);

QuizAttempt quizAttempt({
  required int number,
  required List<int?> answers,
  required DateTime submittedAt,
  Duration duration = const Duration(minutes: 9, seconds: 32),
}) =>
    QuizAttempt(
      sessionId: '$number',
      number: number,
      questions: quizQuestions,
      answers: answers,
      startedAt: submittedAt.subtract(duration),
      submittedAt: submittedAt,
    );

QuizSession quizSession({
  required Duration remaining,
  required List<int?> answers,
  int currentIndex = 3,
  List<int> flaggedIndexes = const [3, 7],
}) {
  final expiresAt = DateTime.now().add(remaining);

  return QuizSession(
    id: 'session',
    attemptNumber: 4,
    questions: quizQuestions,
    answers: answers,
    flaggedIndexes: flaggedIndexes,
    currentIndex: currentIndex,
    startedAt: expiresAt.subtract(QuizConstants.quizDuration),
    expiresAt: expiresAt,
  );
}

Future<FakeQuizRepository> pumpQuizApp(
  WidgetTester tester, {
  QuizOverview overview = const QuizOverview(),
}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(390, 844)
    ..padding = const FakeViewPadding(top: 44, bottom: 34)
    ..viewPadding = const FakeViewPadding(top: 44, bottom: 34);
  addTearDown(tester.view.reset);

  final quizRepository = FakeQuizRepository(overview);
  final repository = MockRepository();
  when(() => repository.isLoggedIn).thenReturn(false);
  when(() => repository.isDarkMode).thenReturn(false);
  when(() => repository.isFirstLaunchApp).thenReturn(false);
  when(() => repository.languageCode).thenReturn(LanguageCode.vi);

  await GetIt.instance.reset();
  GetIt.instance
    ..registerSingleton<Repository>(repository)
    ..registerSingleton<QuizRepository>(quizRepository);
  domain.configureInjection();
  app_di.configureInjection();

  final loader = FontLoader('packages/ui_kit/Inter');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('packages/ui_kit/assets/fonts/Inter-$weight.ttf'));
  }
  await loader.load();

  await tester.pumpWidget(const MyApp(initialResource: LoadInitialResourceOutput()));
  await settle(tester);

  return quizRepository;
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text).last);
  await tester.tap(find.text(text).last);
  await settle(tester);
}

Future<void> disposeQuizApp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 2));
}
