import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizResultStats extends StatelessWidget {
  const QuizResultStats({required this.attempt, super.key});

  final QuizAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Row(
      spacing: Dimens.d10.responsive(),
      children: [
        Expanded(
          child: AppStatCard(
            value: attempt.correctCount,
            label: S.current.correct,
            color: colors.success,
            backgroundColor: colors.successSoft,
          ),
        ),
        Expanded(
          child: AppStatCard(
            value: attempt.wrongCount,
            label: S.current.wrong,
            color: colors.danger,
            backgroundColor: colors.dangerSoft,
          ),
        ),
        Expanded(
          child: AppStatCard(
            value: attempt.blankCount,
            label: S.current.skipped,
            color: colors.textMuted,
            backgroundColor: colors.surface,
          ),
        ),
      ],
    );
  }
}
