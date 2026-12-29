import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizTimeUpDialog extends StatelessWidget {
  const QuizTimeUpDialog({required this.attempt, required this.onPressed, super.key});

  final QuizAttempt attempt;
  final Func0<void> onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Dialog(
      backgroundColor: colors.studySurface,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: Dimens.d26.responsive()),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.d28.responsive()),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          Dimens.d21.responsive(),
          Dimens.d29.responsive(),
          Dimens.d21.responsive(),
          Dimens.d24.responsive(),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: Dimens.d74.responsive(),
              height: Dimens.d74.responsive(),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: colors.studyWarningSoft, shape: BoxShape.circle),
              child: Assets.images.clock.svg(height: Dimens.d47.responsive()),
            ),
            AppSpacing.vertical(Dimens.d15.responsive()),
            Text(
              S.current.timeUp,
              textAlign: TextAlign.center,
              style: AppTextStyles.study(
                size: Dimens.d22.responsive(),
                weight: FontWeight.w700,
              ),
            ),
            AppSpacing.vertical(Dimens.d10.responsive()),
            Text(
              S.current.autoSubmittedSummary(attempt.answeredCount, attempt.blankCount),
              textAlign: TextAlign.center,
              style: AppTextStyles.study(
                size: Dimens.d15.responsive(),
                color: colors.studyMuted,
                height: 1.6,
              ),
            ),
            AppSpacing.vertical(Dimens.d38.responsive()),
            AppButton(text: S.current.viewResult, onPressed: onPressed.call),
          ],
        ),
      ),
    );
  }
}
