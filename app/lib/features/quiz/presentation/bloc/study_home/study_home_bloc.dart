import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../../app.dart';
import 'study_home.dart';

@Injectable()
class StudyHomeBloc extends BaseBloc<StudyHomeEvent, StudyHomeState> {
  StudyHomeBloc(
    this._watchQuizOverviewUseCase,
    this._startQuizUseCase,
    this._submitQuizUseCase,
  ) : super(const StudyHomeState()) {
    on<StudyHomePageInitiated>(
      _onStudyHomePageInitiated,
      transformer: log(),
    );

    on<StudyHomeOverviewChanged>(_onStudyHomeOverviewChanged);

    on<StudyHomeTicked>(_onStudyHomeTicked);

    on<StudyHomePrimaryButtonPressed>(
      _onStudyHomePrimaryButtonPressed,
      transformer: exhaustMap(),
    );

    on<StudyHomeSessionExpired>(
      _onStudyHomeSessionExpired,
      transformer: exhaustMap(),
    );
  }

  final WatchQuizOverviewUseCase _watchQuizOverviewUseCase;
  final StartQuizUseCase _startQuizUseCase;
  final SubmitQuizUseCase _submitQuizUseCase;

  FutureOr<void> _onStudyHomePageInitiated(
    StudyHomePageInitiated event,
    Emitter<StudyHomeState> emit,
  ) {
    return runBlocCatching(
      handleLoading: false,
      action: () async {
        _watchQuizOverviewUseCase
            .execute(const WatchQuizOverviewInput())
            .listen((overview) => add(StudyHomeOverviewChanged(overview: overview)))
            .disposeBy(disposeBag);
        Stream<void>.periodic(const Duration(seconds: 1))
            .listen((_) => add(const StudyHomeTicked()))
            .disposeBy(disposeBag);
      },
    );
  }

  void _onStudyHomeOverviewChanged(
    StudyHomeOverviewChanged event,
    Emitter<StudyHomeState> emit,
  ) {
    emit(state.copyWith(
      overview: event.overview,
      remainingSeconds: event.overview.session?.remainingSecondsAt(DateTime.now()) ?? 0,
    ));
    _submitIfExpired();
  }

  void _onStudyHomeTicked(StudyHomeTicked event, Emitter<StudyHomeState> emit) {
    final now = DateTime.now();
    emit(state.copyWith(
      remainingSeconds: state.overview.session?.remainingSecondsAt(now) ?? 0,
      retrySeconds: _retrySecondsAt(now),
    ));
    _submitIfExpired();
  }

  int _retrySecondsAt(DateTime time) {
    final milliseconds = state.retryAt?.difference(time).inMilliseconds ?? 0;

    return milliseconds <= 0 ? 0 : (milliseconds / Duration.millisecondsPerSecond).ceil();
  }

  void _submitIfExpired() {
    if (state.overview.session != null &&
        state.remainingSeconds == 0 &&
        navigator.getCurrentRouteName(useRootNavigator: true) == StudyHomeRoute.name) {
      add(const StudyHomeSessionExpired());
    }
  }

  FutureOr<void> _onStudyHomePrimaryButtonPressed(
    StudyHomePrimaryButtonPressed event,
    Emitter<StudyHomeState> emit,
  ) async {
    if (!state.isPrimaryButtonEnabled) {
      return;
    }

    final session = state.overview.session;
    if (session != null) {
      if (session.remainingSecondsAt(DateTime.now()) == 0) {
        add(const StudyHomeSessionExpired());
      } else {
        unawaited(navigator.push(AppRouteInfo.quiz(session)));
      }

      return;
    }

    await runBlocCatching(
      handleLoading: false,
      handleError: false,
      doOnSubscribe: () async => emit(state.copyWith(isStarting: true)),
      action: () async {
        final output = await _startQuizUseCase.execute(const StartQuizInput());
        emit(state.copyWith(loadError: StudyHomeLoadError.none));
        unawaited(navigator.push(AppRouteInfo.quiz(output.session)));
      },
      doOnError: (e) async {
        final isRateLimited =
            e is RemoteException && e.httpErrorCode == QuizConstants.rateLimitHttpCode;
        emit(state.copyWith(
          loadError:
              isRateLimited ? StudyHomeLoadError.tooManyRequests : StudyHomeLoadError.connection,
          retryAt: isRateLimited ? DateTime.now().add(QuizConstants.rateLimitRetryDuration) : null,
          retrySeconds: isRateLimited ? QuizConstants.rateLimitRetryDuration.inSeconds : 0,
        ));
      },
      doOnEventCompleted: () async => emit(state.copyWith(isStarting: false)),
    );
  }

  FutureOr<void> _onStudyHomeSessionExpired(
    StudyHomeSessionExpired event,
    Emitter<StudyHomeState> emit,
  ) {
    return runBlocCatching(
      handleLoading: false,
      action: () async {
        final output = await _submitQuizUseCase.execute(const SubmitQuizInput());
        final attempt = output.attempt;
        if (attempt != null) {
          unawaited(navigator.push(
            AppRouteInfo.quizResult(attempt, isTimeUp: output.isTimeUp),
          ));
        }
      },
    );
  }
}
