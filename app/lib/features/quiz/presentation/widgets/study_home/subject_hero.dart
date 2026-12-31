import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class SubjectHero extends StatelessWidget {
  const SubjectHero({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Container(
      width: double.infinity,
      height: Dimens.d190.responsive(),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(Dimens.d24.responsive()),
      ),
      child: Stack(
        children: [
          Positioned(
            top: Dimens.d31.responsive(),
            right: Dimens.d10.responsive(),
            child: Assets.images.computer.image(
              width: Dimens.d130.responsive(),
              fit: BoxFit.fitWidth,
              filterQuality: FilterQuality.high,
            ),
          ),
          AppMargin(
            left: Dimens.d20.responsive(),
            top: Dimens.d27.responsive(),
            right: Dimens.d145.responsive(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppMargin(
                  bottom: Dimens.d1.responsive(),
                  child: Text(
                    S.current.examPractice,
                    style: AppTextStyles.base(
                      size: Dimens.d12.responsive(),
                      weight: FontWeight.w700,
                      color: colors.onPrimaryMuted,
                    ),
                  ),
                ),
                AppMargin(
                  bottom: Dimens.d1.responsive(),
                  child: Text(
                    S.current.subjectInformatics,
                    style: AppTextStyles.base(
                      size: Dimens.d28.responsive(),
                      weight: FontWeight.w700,
                      color: colors.surface,
                    ),
                  ),
                ),
                AppMargin(
                  bottom: Dimens.d25.responsive(),
                  child: Text(
                    S.current.quizSummary(
                      QuizConstants.questionCount,
                      QuizConstants.quizDuration.inMinutes,
                    ),
                    style: AppTextStyles.base(
                      size: Dimens.d15.responsive(),
                      color: colors.primarySoft,
                    ),
                  ),
                ),
                AppPill(
                  text: S.current.multipleChoice,
                  minWidth: Dimens.d133.responsive(),
                  backgroundColor: colors.primaryDark,
                  textColor: colors.surface,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
