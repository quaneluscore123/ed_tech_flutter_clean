import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizSubmitSheet extends StatelessWidget {
  const QuizSubmitSheet({required this.session, super.key});

  final QuizSession session;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final blankIndexes = session.blankIndexes;

    return AppBottomSheet(
      title: S.current.submitNow,
      bottom: AppButton(
        text: S.current.confirmSubmit,
        onPressed: () => Navigator.of(context).pop(const QuizSheetSubmitted()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSpacing.vertical(Dimens.d18.responsive()),
          Row(
            children: [
              Expanded(
                child: QuizStatCard(
                  value: session.answeredCount,
                  label: S.current.answered,
                  color: colors.studyPrimary,
                  backgroundColor: colors.studyPrimarySoft,
                ),
              ),
              AppSpacing.horizontal(Dimens.d10.responsive()),
              Expanded(
                child: QuizStatCard(
                  value: session.blankCount,
                  label: S.current.stillBlank,
                  color: colors.studyDanger,
                  backgroundColor: colors.studyDangerSoft,
                ),
              ),
              AppSpacing.horizontal(Dimens.d10.responsive()),
              Expanded(
                child: QuizStatCard(
                  value: session.flaggedIndexes.length,
                  label: S.current.flag,
                  color: colors.studyWarning,
                  backgroundColor: colors.studyWarningSoft,
                ),
              ),
            ],
          ),
          AppSpacing.vertical(Dimens.d25.responsive()),
          Text(
            blankIndexes.isEmpty
                ? S.current.allQuestionsAnswered
                : S.current.questionsWithoutAnswer(
                    blankIndexes.map((index) => index + 1).join(', '),
                  ),
            style: AppTextStyles.study(
              size: Dimens.d17.responsive(),
              weight: FontWeight.w700,
            ),
          ),
          AppSpacing.vertical(Dimens.d6.responsive()),
          Text(
            S.current.cannotEditAfterSubmit,
            style: AppTextStyles.study(
              size: Dimens.d15.responsive(),
              color: colors.studyMuted,
            ),
          ),
          AppSpacing.vertical(Dimens.d23.responsive()),
          if (blankIndexes.isNotEmpty)
            Center(
              child: AppLink(
                text: S.current.backToQuestion(blankIndexes.first + 1),
                size: Dimens.d15.responsive(),
                onPressed: () => Navigator.of(context).pop(
                  QuizSheetQuestionSelected(blankIndexes.first),
                ),
              ),
            ),
          AppSpacing.vertical(Dimens.d18.responsive()),
        ],
      ),
    );
  }
}
