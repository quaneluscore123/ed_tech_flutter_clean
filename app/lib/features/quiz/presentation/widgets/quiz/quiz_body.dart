import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizBody extends StatelessWidget {
  const QuizBody({
    required this.session,
    required this.isLowTime,
    required this.onQuestionOpened,
    required this.onQuestionListPressed,
    required this.onFlagPressed,
    required this.onOptionPressed,
    required this.onClearPressed,
    required this.onSubmitPressed,
    super.key,
  });

  final QuizSession session;
  final bool isLowTime;
  final ValueChanged<int> onQuestionOpened;
  final VoidCallback onQuestionListPressed;
  final VoidCallback onFlagPressed;
  final ValueChanged<int> onOptionPressed;
  final VoidCallback onClearPressed;
  final VoidCallback onSubmitPressed;

  @override
  Widget build(BuildContext context) {
    return AppPageBody(
      bottom: QuizBottomBar(
        session: session,
        isLowTime: isLowTime,
        onPreviousPressed: () => onQuestionOpened(session.currentIndex - 1),
        onNextPressed: () =>
            session.isLastQuestion ? onSubmitPressed() : onQuestionOpened(session.currentIndex + 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppMargin(
            bottom: Dimens.d21.responsive(),
            child:
                QuizProgressHeader(session: session, onQuestionListPressed: onQuestionListPressed),
          ),
          AppMargin(
            bottom: Dimens.d13.responsive(),
            child: QuizQuestionHeader(session: session, onFlagPressed: onFlagPressed),
          ),
          QuizQuestionView(
            question: session.currentQuestion,
            statusOf: (index) =>
                index == session.currentAnswer ? QuizOptionStatus.selected : QuizOptionStatus.idle,
            onOptionPressed: onOptionPressed,
          ),
          if (session.currentAnswer != null)
            AppMargin(
              top: Dimens.d26.responsive(),
              child: Center(
                child: AppLink(text: S.current.clearAnswer, onPressed: onClearPressed),
              ),
            ),
        ],
      ),
    );
  }
}
