import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';

class QuizAttemptTile extends StatelessWidget {
  const QuizAttemptTile({
    required this.attempt,
    required this.onPressed,
    super.key,
  });

  final QuizAttempt attempt;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          height: Dimens.d70.responsive(),
          padding: EdgeInsets.symmetric(horizontal: Dimens.d12.responsive()),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
            border: Border.all(color: colors.border),
          ),
          child: Row(
            children: [
              AppMargin(
                right: Dimens.d14.responsive(),
                child: Container(
                  width: Dimens.d44.responsive(),
                  height: Dimens.d44.responsive(),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: attempt.isPassed ? colors.successSoft : colors.warningSoft,
                    borderRadius: BorderRadius.circular(Dimens.d12.responsive()),
                  ),
                  child: FittedBox(
                    child: Text(
                      '${attempt.correctCount}/${attempt.total}',
                      style: AppTextStyles.base(
                        size: Dimens.d14.responsive(),
                        weight: FontWeight.w700,
                        color: attempt.isPassed ? colors.success : colors.warning,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppMargin(
                      bottom: Dimens.d4.responsive(),
                      child: Text(
                        S.current.attemptTitle(attempt.number, S.current.subjectInformatics),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.base(
                          size: Dimens.d15.responsive(),
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      QuizFormat.dateAndTime(attempt.submittedAt),
                      style: AppTextStyles.base(
                        size: Dimens.d13.responsive(),
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              AppMargin(
                right: Dimens.d5.responsive(),
                child: AppIcon(
                  type: AppIconType.chevron,
                  size: Dimens.d14.responsive(),
                  color: colors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
