import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizBottomBar extends StatelessWidget {
  const QuizBottomBar({
    required this.session,
    required this.isLowTime,
    required this.onPreviousPressed,
    required this.onNextPressed,
    super.key,
  });

  final QuizSession session;
  final bool isLowTime;
  final VoidCallback onPreviousPressed;
  final VoidCallback onNextPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLowTime)
          Container(
            width: double.infinity,
            constraints: BoxConstraints(minHeight: Dimens.d42.responsive()),
            alignment: Alignment.center,
            margin: EdgeInsets.only(bottom: Dimens.d20.responsive()),
            padding: EdgeInsets.all(Dimens.d10.responsive()),
            decoration: BoxDecoration(
              color: colors.studyDangerSoft,
              borderRadius: BorderRadius.circular(Dimens.d12.responsive()),
            ),
            child: Text(
              S.current.lowTimeWarning,
              textAlign: TextAlign.center,
              style: AppTextStyles.study(
                size: Dimens.d14.responsive(),
                color: colors.studyDanger,
              ),
            ),
          ),
        QuizNavigationButtons(
          previousText: S.current.previousQuestion,
          nextText: session.isLastQuestion ? S.current.submitQuiz : S.current.nextQuestion,
          onPreviousPressed: session.isFirstQuestion ? null : onPreviousPressed,
          onNextPressed: onNextPressed,
        ),
      ],
    );
  }
}
