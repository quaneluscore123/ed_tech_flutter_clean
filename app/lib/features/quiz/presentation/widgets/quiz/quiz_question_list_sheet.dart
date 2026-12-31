import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizQuestionListSheet extends StatelessWidget {
  const QuizQuestionListSheet({required this.session, super.key});

  final QuizSession session;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return AppBottomSheet(
      title: S.current.questionListTitle,
      bottom: AppButton(
        text: S.current.submitQuiz,
        onPressed: () => Navigator.of(context).pop(const QuizSheetSubmitted()),
      ),
      child: Column(
        children: [
          AppMargin(
            top: Dimens.d14.responsive(),
            bottom: Dimens.d23.responsive(),
            child: Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: Dimens.d28.responsive(),
                    runSpacing: Dimens.d8.responsive(),
                    children: [
                      AppLegend(
                        color: colors.primary,
                        text: S.current.legendAnswered(session.answeredCount),
                      ),
                      AppLegend(
                        color: colors.track,
                        text: S.current.legendBlank(session.blankCount),
                      ),
                      AppLegend(
                        color: colors.highlight,
                        text: S.current.legendFlagged(session.flaggedIndexes.length),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AppMargin(
            bottom: Dimens.d38.responsive(),
            child: QuizQuestionGrid(
              itemCount: session.questions.length,
              itemBuilder: (context, index) => _QuestionCell(
                number: index + 1,
                isAnswered: session.answers[index] != null,
                isCurrent: index == session.currentIndex,
                isFlagged: session.flaggedIndexes.contains(index),
                onPressed: () => Navigator.of(context).pop(QuizSheetQuestionSelected(index)),
              ),
            ),
          ),
          AppMargin(
            bottom: Dimens.d47.responsive(),
            child: Text(
              S.current.selectQuestionHint,
              textAlign: TextAlign.center,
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

class _QuestionCell extends StatelessWidget {
  const _QuestionCell({
    required this.number,
    required this.isAnswered,
    required this.isCurrent,
    required this.isFlagged,
    required this.onPressed,
  });

  final int number;
  final bool isAnswered;
  final bool isCurrent;
  final bool isFlagged;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Semantics(
      button: true,
      selected: isCurrent,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          decoration: BoxDecoration(
            color: isAnswered ? colors.primary : colors.background,
            borderRadius: BorderRadius.circular(Dimens.d14.responsive()),
            border: Border.all(
              color: isCurrent ? colors.text : colors.border,
              width: isCurrent ? 3 : 1,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Text(
                  '$number',
                  style: AppTextStyles.base(
                    size: Dimens.d17.responsive(),
                    weight: FontWeight.w700,
                    color: isAnswered ? colors.surface : colors.text,
                  ),
                ),
              ),
              if (isFlagged)
                Positioned(
                  top: 0,
                  right: isCurrent ? Dimens.d2.responsive() : Dimens.d4.responsive(),
                  child: Assets.images.tickIcon.svg(width: Dimens.d14.responsive()),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
