import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizResumeCard extends StatelessWidget {
  const QuizResumeCard({required this.session, required this.remainingSeconds, super.key});

  final QuizSession session;
  final int remainingSeconds;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppMargin(
            bottom: Dimens.d11.responsive(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppPill(
                  text: S.current.inProgress,
                  minWidth: Dimens.d112.responsive(),
                  backgroundColor: colors.warningSoft,
                  textColor: colors.warning,
                ),
                Text(
                  QuizFormat.clock(remainingSeconds),
                  style: AppTextStyles.base(
                    size: Dimens.d22.responsive(),
                    weight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
          ),
          AppMargin(
            bottom: Dimens.d8.responsive(),
            child: Text(
              S.current.youAreAtQuestion(session.currentIndex + 1),
              style: AppTextStyles.base(
                size: Dimens.d21.responsive(),
                weight: FontWeight.w700,
              ),
            ),
          ),
          AppMargin(
            bottom: Dimens.d13.responsive(),
            child: Text(
              S.current.answeredOfTotalQuestions(session.answeredCount, session.questions.length),
              style: AppTextStyles.base(
                size: Dimens.d15.responsive(),
                color: colors.textMuted,
              ),
            ),
          ),
          AppMargin(
            bottom: Dimens.d24.responsive(),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimens.d4.responsive()),
              child: LinearProgressIndicator(
                value: session.answeredCount / session.questions.length,
                minHeight: Dimens.d8.responsive(),
                color: colors.primary,
                backgroundColor: colors.track,
              ),
            ),
          ),
          AppMargin(
            bottom: Dimens.d10.responsive(),
            child: Text(
              S.current.timeKeepsRunning,
              style: AppTextStyles.base(
                size: Dimens.d14.responsive(),
                color: colors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
