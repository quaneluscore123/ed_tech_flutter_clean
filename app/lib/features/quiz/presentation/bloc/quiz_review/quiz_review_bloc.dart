import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../app.dart';
import 'quiz_review.dart';

@Injectable()
class QuizReviewBloc extends BaseBloc<QuizReviewEvent, QuizReviewState> {
  QuizReviewBloc() : super(const QuizReviewState()) {
    on<QuizReviewPageInitiated>(
      _onQuizReviewPageInitiated,
      transformer: log(),
    );

    on<QuizReviewFilterSelected>(
      _onQuizReviewFilterSelected,
      transformer: log(),
    );

    on<QuizReviewPreviousPressed>(
      _onQuizReviewPreviousPressed,
      transformer: log(),
    );

    on<QuizReviewNextPressed>(
      _onQuizReviewNextPressed,
      transformer: log(),
    );
  }

  void _onQuizReviewPageInitiated(
    QuizReviewPageInitiated event,
    Emitter<QuizReviewState> emit,
  ) {
    final isWrongFilter = event.initialIndex == null && event.attempt.wrongCount > 0;
    emit(state.copyWith(
      attempt: event.attempt,
      filter: isWrongFilter ? QuizReviewFilter.wrong : QuizReviewFilter.all,
      position: event.initialIndex ?? 0,
    ));
  }

  void _onQuizReviewFilterSelected(
    QuizReviewFilterSelected event,
    Emitter<QuizReviewState> emit,
  ) {
    emit(state.copyWith(filter: event.filter, position: 0));
  }

  void _onQuizReviewPreviousPressed(
    QuizReviewPreviousPressed event,
    Emitter<QuizReviewState> emit,
  ) {
    _moveTo(state.position - 1, emit);
  }

  void _onQuizReviewNextPressed(
    QuizReviewNextPressed event,
    Emitter<QuizReviewState> emit,
  ) {
    _moveTo(state.position + 1, emit);
  }

  void _moveTo(int position, Emitter<QuizReviewState> emit) {
    final attempt = state.attempt;
    if (attempt == null || position < 0 || position >= state.filter.indexesOf(attempt).length) {
      return;
    }

    emit(state.copyWith(position: position));
  }
}
