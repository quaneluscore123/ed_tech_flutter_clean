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
      child: AppMargin(
        top: Dimens.d10.responsive(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (attempts.isEmpty)
              AppMessageCard(text: S.current.noAttempts)
            else ...[
              AppMargin(
                bottom: Dimens.d25.responsive(),
                child: QuizProgressChart(
                  attempts: attempts
                      .take(QuizConstants.chartAttemptCount)
                      .toList(growable: false)
                      .reversed
                      .toList(growable: false),
                ),
              ),
              AppMargin(
                bottom: Dimens.d15.responsive(),
                child: Row(
                  children: [
                    Expanded(child: AppSectionTitle(text: S.current.submittedQuizzes)),
                    Text(
                      S.current.attemptCount(attempts.length),
                      style: AppTextStyles.base(
                        size: Dimens.d14.responsive(),
                        color: AppColors.current.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            for (final attempt in attempts)
              AppMargin(
                bottom: Dimens.d9.responsive(),
                child: QuizAttemptTile(
                  attempt: attempt,
                  onPressed: () => onAttemptPressed(attempt),
                ),
              ),
            AppMargin(
              top: Dimens.d14.responsive(),
              child: Text(
                S.current.questionSource,
                textAlign: TextAlign.center,
                style: AppTextStyles.base(
                  size: Dimens.d13.responsive(),
                  color: AppColors.current.textMuted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
