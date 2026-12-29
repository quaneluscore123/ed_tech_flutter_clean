import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../../app.dart';
import 'quiz_history.dart';

@Injectable()
class QuizHistoryBloc extends BaseBloc<QuizHistoryEvent, QuizHistoryState> {
  QuizHistoryBloc(this._watchQuizOverviewUseCase) : super(const QuizHistoryState()) {
    on<QuizHistoryPageInitiated>(
      _onQuizHistoryPageInitiated,
      transformer: log(),
    );

    on<QuizHistoryOverviewChanged>(_onQuizHistoryOverviewChanged);
  }

  final WatchQuizOverviewUseCase _watchQuizOverviewUseCase;

  FutureOr<void> _onQuizHistoryPageInitiated(
    QuizHistoryPageInitiated event,
    Emitter<QuizHistoryState> emit,
  ) {
    return runBlocCatching(
      handleLoading: false,
      action: () async {
        _watchQuizOverviewUseCase
            .execute(const WatchQuizOverviewInput())
            .listen((overview) => add(QuizHistoryOverviewChanged(overview: overview)))
            .disposeBy(disposeBag);
      },
    );
  }

  void _onQuizHistoryOverviewChanged(
    QuizHistoryOverviewChanged event,
    Emitter<QuizHistoryState> emit,
  ) {
    emit(state.copyWith(attempts: event.overview.attempts));
  }
}
