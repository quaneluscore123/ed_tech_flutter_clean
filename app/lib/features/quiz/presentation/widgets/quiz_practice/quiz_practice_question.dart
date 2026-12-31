import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizPracticeQuestion extends StatelessWidget {
  const QuizPracticeQuestion({
    required this.attempt,
    required this.questionIndex,
    required this.position,
    required this.total,
    required this.selectedIndex,
    required this.onOptionPressed,
    required this.onNextPressed,
    super.key,
  });

  final QuizAttempt attempt;
  final int questionIndex;
  final int position;
  final int total;
  final int? selectedIndex;
  final ValueChanged<int> onOptionPressed;
  final VoidCallback onNextPressed;

  @override
  Widget build(BuildContext context) {
    final question = attempt.questions[questionIndex];
    final hasAnswer = selectedIndex != null;

    return AppPageBody(
      bottom: AppButton(
        text: position >= total - 1 ? S.current.finish : S.current.nextQuestion,
        onPressed: hasAnswer ? onNextPressed : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppMargin(
            top: Dimens.d8.responsive(),
            bottom: Dimens.d25.responsive(),
            child: QuizPracticeProgress(position: position, total: total),
          ),
          AppMargin(
            bottom: Dimens.d17.responsive(),
            child: AppPill(
              text: S.current.questionOfAttempt(questionIndex + 1, attempt.number),
              minWidth: Dimens.d143.responsive(),
              backgroundColor: AppColors.current.primarySoft,
              textColor: AppColors.current.primary,
            ),
          ),
          QuizQuestionView(
            question: question,
            statusOf: (index) => _statusOf(question, index),
            onOptionPressed: hasAnswer ? null : onOptionPressed,
          ),
          if (hasAnswer)
            AppMargin(
              top: Dimens.d27.responsive(),
              child: QuizPracticeFeedback(
                attempt: attempt,
                correctIndex: question.correctIndex,
                isCorrect: selectedIndex == question.correctIndex,
              ),
            ),
        ],
      ),
    );
  }

  QuizOptionStatus _statusOf(QuizQuestion question, int index) {
    if (selectedIndex == null) {
      return QuizOptionStatus.idle;
    }
    if (index == question.correctIndex) {
      return QuizOptionStatus.correct;
    }

    return index == selectedIndex ? QuizOptionStatus.wrong : QuizOptionStatus.idle;
  }
}
