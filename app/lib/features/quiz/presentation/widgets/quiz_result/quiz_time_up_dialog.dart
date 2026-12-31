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
      backgroundColor: colors.surface,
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
            AppMargin(
              bottom: Dimens.d15.responsive(),
              child: Container(
                width: Dimens.d74.responsive(),
                height: Dimens.d74.responsive(),
                alignment: Alignment.center,
                decoration: BoxDecoration(color: colors.warningSoft, shape: BoxShape.circle),
                child: Assets.images.clock.svg(height: Dimens.d47.responsive()),
              ),
            ),
            AppMargin(
              bottom: Dimens.d10.responsive(),
              child: Text(
                S.current.timeUp,
                textAlign: TextAlign.center,
                style: AppTextStyles.base(
                  size: Dimens.d22.responsive(),
                  weight: FontWeight.w700,
                ),
              ),
            ),
            AppMargin(
              bottom: Dimens.d38.responsive(),
              child: Text(
                S.current.autoSubmittedSummary(attempt.answeredCount, attempt.blankCount),
                textAlign: TextAlign.center,
                style: AppTextStyles.base(
                  size: Dimens.d15.responsive(),
                  color: colors.textMuted,
                  height: 1.6,
                ),
              ),
            ),
            AppButton(text: S.current.viewResult, onPressed: onPressed.call),
          ],
        ),
      ),
    );
  }
}
