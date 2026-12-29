import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizResultStats extends StatelessWidget {
  const QuizResultStats({required this.attempt, super.key});

  final QuizAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Row(
      children: [
        Expanded(
          child: QuizStatCard(
            value: attempt.correctCount,
            label: S.current.correct,
            color: colors.studySuccess,
            backgroundColor: colors.studySuccessSoft,
          ),
        ),
        AppSpacing.horizontal(Dimens.d10.responsive()),
        Expanded(
          child: QuizStatCard(
            value: attempt.wrongCount,
            label: S.current.wrong,
            color: colors.studyDanger,
            backgroundColor: colors.studyDangerSoft,
          ),
        ),
        AppSpacing.horizontal(Dimens.d10.responsive()),
        Expanded(
          child: QuizStatCard(
            value: attempt.blankCount,
            label: S.current.skipped,
            color: colors.studyMuted,
            backgroundColor: colors.studySurface,
          ),
        ),
      ],
    );
  }
}
