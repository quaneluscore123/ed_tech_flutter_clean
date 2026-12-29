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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppPill(
                text: S.current.inProgress,
                minWidth: Dimens.d112.responsive(),
                backgroundColor: colors.studyWarningSoft,
                textColor: colors.studyWarning,
              ),
              Text(
                QuizFormat.clock(remainingSeconds),
                style: AppTextStyles.study(
                  size: Dimens.d22.responsive(),
                  weight: FontWeight.w700,
                  color: colors.studyPrimary,
                ),
              ),
            ],
          ),
          AppSpacing.vertical(Dimens.d11.responsive()),
          Text(
            S.current.youAreAtQuestion(session.currentIndex + 1),
            style: AppTextStyles.study(
              size: Dimens.d21.responsive(),
              weight: FontWeight.w700,
            ),
          ),
          AppSpacing.vertical(Dimens.d8.responsive()),
          Text(
            S.current.answeredOfTotalQuestions(session.answeredCount, session.questions.length),
            style: AppTextStyles.study(
              size: Dimens.d15.responsive(),
              color: colors.studyMuted,
            ),
          ),
          AppSpacing.vertical(Dimens.d13.responsive()),
          ClipRRect(
            borderRadius: BorderRadius.circular(Dimens.d4.responsive()),
            child: LinearProgressIndicator(
              value: session.answeredCount / session.questions.length,
              minHeight: Dimens.d8.responsive(),
              color: colors.studyPrimary,
              backgroundColor: colors.studyTrack,
            ),
          ),
          AppSpacing.vertical(Dimens.d24.responsive()),
          Text(
            S.current.timeKeepsRunning,
            style: AppTextStyles.study(
              size: Dimens.d14.responsive(),
              color: colors.studyMuted,
            ),
          ),
          AppSpacing.vertical(Dimens.d10.responsive()),
        ],
      ),
    );
  }
}
