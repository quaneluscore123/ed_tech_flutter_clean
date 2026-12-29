import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';
import '../../bloc/quiz_practice/quiz_practice.dart';

class QuizPracticeBody extends StatelessWidget {
  const QuizPracticeBody({
    required this.state,
    required this.onOptionPressed,
    required this.onNextPressed,
    required this.onFinishPressed,
    super.key,
  });

  final QuizPracticeState state;
  final ValueChanged<int> onOptionPressed;
  final VoidCallback onNextPressed;
  final VoidCallback onFinishPressed;

  @override
  Widget build(BuildContext context) {
    final attempt = state.attempt;
    if (attempt == null || state.indexes.isEmpty) {
      return const SizedBox.shrink();
    }

    if (state.isFinished) {
      return AppPageBody(
        bottom: AppButton(text: S.current.viewResult, onPressed: onFinishPressed),
        child: QuizPracticeSummary(
          attempt: attempt,
          correctCount: state.correctCount,
          total: state.indexes.length,
        ),
      );
    }

    final questionIndex = state.indexes[state.position];

    return QuizPracticeQuestion(
      key: ValueKey(questionIndex),
      attempt: attempt,
      questionIndex: questionIndex,
      position: state.position,
      total: state.indexes.length,
      selectedIndex: state.selectedIndex,
      onOptionPressed: onOptionPressed,
      onNextPressed: onNextPressed,
    );
  }
}
