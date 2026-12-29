import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';
import 'quiz_result.dart';

@Injectable()
class QuizResultBloc extends BaseBloc<QuizResultEvent, QuizResultState> {
  QuizResultBloc() : super(const QuizResultState()) {
    on<QuizResultPageInitiated>(
      _onQuizResultPageInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onQuizResultPageInitiated(
    QuizResultPageInitiated event,
    Emitter<QuizResultState> emit,
  ) {
    emit(state.copyWith(attempt: event.attempt));
    if (event.isTimeUp) {
      unawaited(navigator.showGeneralDialog(
        AppPopupInfo.quizTimeUp(event.attempt),
        barrierDismissible: false,
        barrierColor: AppColors.current.studyBarrier,
      ));
    }
  }
}
