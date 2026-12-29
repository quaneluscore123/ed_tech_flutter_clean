import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../app.dart';
import 'quiz_practice.dart';

@Injectable()
class QuizPracticeBloc extends BaseBloc<QuizPracticeEvent, QuizPracticeState> {
  QuizPracticeBloc() : super(const QuizPracticeState()) {
    on<QuizPracticePageInitiated>(
      _onQuizPracticePageInitiated,
      transformer: log(),
    );

    on<QuizPracticeOptionSelected>(
      _onQuizPracticeOptionSelected,
      transformer: log(),
    );

    on<QuizPracticeNextPressed>(
      _onQuizPracticeNextPressed,
      transformer: exhaustMap(),
    );
  }

  void _onQuizPracticePageInitiated(
    QuizPracticePageInitiated event,
    Emitter<QuizPracticeState> emit,
  ) {
    emit(QuizPracticeState(attempt: event.attempt));
  }

  void _onQuizPracticeOptionSelected(
    QuizPracticeOptionSelected event,
    Emitter<QuizPracticeState> emit,
  ) {
    final attempt = state.attempt;
    if (attempt == null || state.selectedIndex != null) {
      return;
    }

    final question = attempt.questions[state.indexes[state.position]];
    emit(state.copyWith(
      selectedIndex: event.index,
      correctCount: state.correctCount + (event.index == question.correctIndex ? 1 : 0),
    ));
  }

  void _onQuizPracticeNextPressed(
    QuizPracticeNextPressed event,
    Emitter<QuizPracticeState> emit,
  ) {
    if (state.selectedIndex == null) {
      return;
    }

    if (state.isLastQuestion) {
      emit(state.copyWith(isFinished: true));
    } else {
      emit(state.copyWith(position: state.position + 1, selectedIndex: null));
    }
  }
}
