import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizProgressHeader extends StatelessWidget {
  const QuizProgressHeader({required this.session, required this.onQuestionListPressed, super.key});

  final QuizSession session;
  final VoidCallback onQuestionListPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppSpacing.vertical(Dimens.d2.responsive()),
        Row(
          children: [
            Expanded(
              child: Text(
                S.current.answeredOfTotal(session.answeredCount, session.questions.length),
                style: AppTextStyles.study(
                  size: Dimens.d14.responsive(),
                  weight: FontWeight.w700,
                  color: AppColors.current.studyMuted,
                ),
              ),
            ),
            AppLink(text: S.current.questionList, onPressed: onQuestionListPressed),
          ],
        ),
        AppSpacing.vertical(Dimens.d3.responsive()),
        QuizSegmentedProgress(
          segments: session.answers.map((answer) => answer != null).toList(growable: false),
        ),
      ],
    );
  }
}
