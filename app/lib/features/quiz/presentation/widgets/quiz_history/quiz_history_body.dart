import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizHistoryBody extends StatelessWidget {
  const QuizHistoryBody({required this.attempts, required this.onAttemptPressed, super.key});

  final List<QuizAttempt> attempts;
  final ValueChanged<QuizAttempt> onAttemptPressed;

  @override
  Widget build(BuildContext context) {
    return AppPageBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSpacing.vertical(Dimens.d10.responsive()),
          if (attempts.isEmpty)
            AppMessageCard(text: S.current.noAttempts)
          else ...[
            QuizProgressChart(
              attempts: attempts
                  .take(QuizConstants.chartAttemptCount)
                  .toList(growable: false)
                  .reversed
                  .toList(growable: false),
            ),
            AppSpacing.vertical(Dimens.d25.responsive()),
            Row(
              children: [
                Expanded(child: AppSectionTitle(text: S.current.submittedQuizzes)),
                Text(
                  S.current.attemptCount(attempts.length),
                  style: AppTextStyles.study(
                    size: Dimens.d14.responsive(),
                    color: AppColors.current.studyMuted,
                  ),
                ),
              ],
            ),
            AppSpacing.vertical(Dimens.d15.responsive()),
          ],
          for (final attempt in attempts)
            Padding(
              padding: EdgeInsets.only(bottom: Dimens.d9.responsive()),
              child: QuizAttemptTile(
                attempt: attempt,
                onPressed: () => onAttemptPressed(attempt),
              ),
            ),
          AppSpacing.vertical(Dimens.d14.responsive()),
          Text(
            S.current.questionSource,
            textAlign: TextAlign.center,
            style: AppTextStyles.study(
              size: Dimens.d13.responsive(),
              color: AppColors.current.studyMuted,
            ),
          ),
        ],
      ),
    );
  }
}
