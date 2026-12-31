import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';

import '../../../../../app.dart';
import 'quiz.dart';

@Injectable()
class QuizBloc extends BaseBloc<QuizEvent, QuizState> {
  QuizBloc(this._saveQuizSessionUseCase, this._submitQuizUseCase) : super(const QuizState()) {
    on<QuizPageInitiated>(
      _onQuizPageInitiated,
      transformer: log(),
    );

    on<QuizTicked>(_onQuizTicked);

    on<QuizOptionSelected>(
      _onQuizOptionSelected,
      transformer: log(),
    );

    on<QuizAnswerCleared>(
      _onQuizAnswerCleared,
      transformer: log(),
    );

    on<QuizFlagToggled>(
      _onQuizFlagToggled,
      transformer: log(),
    );

    on<QuizQuestionOpened>(
      _onQuizQuestionOpened,
      transformer: log(),
    );

    on<QuizSubmitted>(
      _onQuizSubmitted,
      transformer: exhaustMap(),
    );
  }

  final SaveQuizSessionUseCase _saveQuizSessionUseCase;
  final SubmitQuizUseCase _submitQuizUseCase;

  void _onQuizPageInitiated(QuizPageInitiated event, Emitter<QuizState> emit) {
    emit(state.copyWith(
      session: event.session,
      remainingSeconds: event.session.remainingSecondsAt(DateTime.now()),
    ));
    Stream<void>.periodic(const Duration(seconds: 1))
        .listen((_) => add(const QuizTicked()))
        .disposeBy(disposeBag);
  }

  void _onQuizTicked(QuizTicked event, Emitter<QuizState> emit) {
    final session = state.session;
    if (session == null || state.isSubmitting) {
      return;
    }

    final remainingSeconds = session.remainingSecondsAt(DateTime.now());
    emit(state.copyWith(remainingSeconds: remainingSeconds));
    if (remainingSeconds == 0) {
      add(const QuizSubmitted());
    }
  }

  FutureOr<void> _onQuizOptionSelected(QuizOptionSelected event, Emitter<QuizState> emit) {
    return _updateSession(emit, (session) => _withAnswer(session, event.index));
  }

  FutureOr<void> _onQuizAnswerCleared(QuizAnswerCleared event, Emitter<QuizState> emit) {
    return _updateSession(emit, (session) => _withAnswer(session, null));
  }

  FutureOr<void> _onQuizFlagToggled(QuizFlagToggled event, Emitter<QuizState> emit) {
    return _updateSession(
      emit,
      (session) => session.copyWith(
        flaggedIndexes: session.isCurrentFlagged
            ? session.flaggedIndexes.where((index) => index != session.currentIndex).toList()
            : [...session.flaggedIndexes, session.currentIndex],
      ),
    );
  }

  FutureOr<void> _onQuizQuestionOpened(QuizQuestionOpened event, Emitter<QuizState> emit) {
    return _updateSession(
      emit,
      (session) => session.copyWith(
        currentIndex: event.index.clamp(0, session.questions.length - 1),
      ),
    );
  }

  FutureOr<void> _onQuizSubmitted(QuizSubmitted event, Emitter<QuizState> emit) {
    return runBlocCatching(
      handleLoading: false,
      doOnSubscribe: () async => emit(state.copyWith(isSubmitting: true)),
      action: () async {
        final output = await _submitQuizUseCase.execute(const SubmitQuizInput());
        final attempt = output.attempt;
        if (attempt == null) {
          navigator.popUntilRoot(useRootNavigator: true);
        } else {
          unawaited(navigator.replace(
            AppRouteInfo.quizResult(attempt, isTimeUp: output.isTimeUp),
          ));
        }
      },
      doOnError: (_) async {
        emit(state.copyWith(isSubmitting: false));
        navigator.showErrorSnackBar(S.current.quizSaveFailed);
      },
    );
  }

  QuizSession _withAnswer(QuizSession session, int? answer) {
    return session.copyWith(
      answers: [...session.answers]..[session.currentIndex] = answer,
    );
  }

  Future<void> _updateSession(
    Emitter<QuizState> emit,
    QuizSession Function(QuizSession session) update,
  ) async {
    final session = state.session;
    if (session == null || state.isSubmitting) {
      return;
    }

    if (session.remainingSecondsAt(DateTime.now()) == 0) {
      add(const QuizSubmitted());

      return;
    }

    final updatedSession = update(session);
    emit(state.copyWith(session: updatedSession));
    await runBlocCatching(
      handleLoading: false,
      action: () async {
        await _saveQuizSessionUseCase.execute(SaveQuizSessionInput(session: updatedSession));
      },
    );
  }
}
