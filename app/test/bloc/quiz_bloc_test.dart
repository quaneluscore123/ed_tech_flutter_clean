// ignore_for_file: missing_run_bloc_catching
import 'package:app/app.dart';
import 'package:app/features/quiz/presentation/bloc/quiz/quiz.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';

import '../quiz_test_app.dart';

class MockAppNavigator extends Mock implements AppNavigator {}

class MockSaveQuizSessionUseCase extends Mock implements SaveQuizSessionUseCase {}

class MockSubmitQuizUseCase extends Mock implements SubmitQuizUseCase {}

class MockCommonBloc extends Mock implements CommonBloc {}

void main() {
  late MockAppNavigator navigator;
  late MockSubmitQuizUseCase submitQuizUseCase;
  late DisposeBag disposeBag;

  final attempt = quizAttempt(
    number: 1,
    answers: List.filled(QuizConstants.questionCount, 2),
    submittedAt: DateTime(2026, 1, 5, 9, 30),
  );

  setUpAll(() async {
    await S.load(const Locale('vi'));
    registerFallbackValue(const LoadingVisibilityEmitted(isLoading: false));
  });

  setUp(() {
    navigator = MockAppNavigator();
    submitQuizUseCase = MockSubmitQuizUseCase();
    disposeBag = DisposeBag();
  });

  tearDown(() => disposeBag.dispose());

  QuizBloc createBloc() {
    final commonBloc = MockCommonBloc();
    when(() => commonBloc.add(any())).thenAnswer((invocation) {
      final event = invocation.positionalArguments.first;
      if (event is ExceptionEmitted) {
        event.appExceptionWrapper.exceptionCompleter?.complete();
      }
    });

    return QuizBloc(MockSaveQuizSessionUseCase(), submitQuizUseCase)
      ..navigator = navigator
      ..commonBloc = commonBloc
      ..disposeBag = disposeBag;
  }

  blocTest<QuizBloc, QuizState>(
    'opens the result after submitting',
    setUp: () {
      when(() => submitQuizUseCase.execute(const SubmitQuizInput()))
          .thenAnswer((_) async => SubmitQuizOutput(attempt: attempt));
      when(() => navigator.replace(AppRouteInfo.quizResult(attempt))).thenAnswer((_) async => null);
    },
    build: createBloc,
    act: (bloc) => bloc.add(const QuizSubmitted()),
    expect: () => [const QuizState(isSubmitting: true)],
    verify: (_) => verify(() => navigator.replace(AppRouteInfo.quizResult(attempt))).called(1),
  );

  blocTest<QuizBloc, QuizState>(
    'returns home when there is no session to submit',
    setUp: () => when(() => submitQuizUseCase.execute(const SubmitQuizInput()))
        .thenAnswer((_) async => const SubmitQuizOutput()),
    build: createBloc,
    act: (bloc) => bloc.add(const QuizSubmitted()),
    expect: () => [const QuizState(isSubmitting: true)],
    verify: (_) => verify(() => navigator.popUntilRoot(useRootNavigator: true)).called(1),
  );

  blocTest<QuizBloc, QuizState>(
    'unlocks the quiz and shows a message when the attempt is not saved',
    setUp: () => when(() => submitQuizUseCase.execute(const SubmitQuizInput()))
        .thenThrow(const AppUncaughtException('failed')),
    build: createBloc,
    act: (bloc) => bloc.add(const QuizSubmitted()),
    expect: () => [const QuizState(isSubmitting: true), const QuizState()],
    verify: (_) =>
        verify(() => navigator.showErrorSnackBar('Chưa lưu được bài. Vui lòng thử lại.')).called(1),
  );
}
