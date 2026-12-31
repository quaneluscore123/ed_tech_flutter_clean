import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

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
      child: AppMargin(
        bottom: Dimens.d18.responsive(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppMargin(
              top: Dimens.d18.responsive(),
              bottom: Dimens.d25.responsive(),
              child: Row(
                spacing: Dimens.d10.responsive(),
                children: [
                  Expanded(
                    child: AppStatCard(
                      value: session.answeredCount,
                      label: S.current.answered,
                      color: colors.primary,
                      backgroundColor: colors.primarySoft,
                    ),
                  ),
                  Expanded(
                    child: AppStatCard(
                      value: session.blankCount,
                      label: S.current.stillBlank,
                      color: colors.danger,
                      backgroundColor: colors.dangerSoft,
                    ),
                  ),
                  Expanded(
                    child: AppStatCard(
                      value: session.flaggedIndexes.length,
                      label: S.current.flag,
                      color: colors.warning,
                      backgroundColor: colors.warningSoft,
                    ),
                  ),
                ],
              ),
            ),
            AppMargin(
              bottom: Dimens.d6.responsive(),
              child: Text(
                blankIndexes.isEmpty
                    ? S.current.allQuestionsAnswered
                    : S.current.questionsWithoutAnswer(
                        blankIndexes.map((index) => index + 1).join(', '),
                      ),
                style: AppTextStyles.base(
                  size: Dimens.d17.responsive(),
                  weight: FontWeight.w700,
                ),
              ),
            ),
            AppMargin(
              bottom: Dimens.d23.responsive(),
              child: Text(
                S.current.cannotEditAfterSubmit,
                style: AppTextStyles.base(
                  size: Dimens.d15.responsive(),
                  color: colors.textMuted,
                ),
              ),
            ),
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
          ],
        ),
      ),
    );
  }
}
