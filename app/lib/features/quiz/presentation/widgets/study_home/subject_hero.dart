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
        color: colors.studyPrimary,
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
          Padding(
            padding: EdgeInsets.fromLTRB(
              Dimens.d20.responsive(),
              Dimens.d27.responsive(),
              Dimens.d145.responsive(),
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.current.examPractice,
                  style: AppTextStyles.study(
                    size: Dimens.d12.responsive(),
                    weight: FontWeight.w700,
                    color: colors.studyHeroLabel,
                  ),
                ),
                AppSpacing.vertical(Dimens.d1.responsive()),
                Text(
                  S.current.subjectInformatics,
                  style: AppTextStyles.study(
                    size: Dimens.d28.responsive(),
                    weight: FontWeight.w700,
                    color: colors.studySurface,
                  ),
                ),
                AppSpacing.vertical(Dimens.d1.responsive()),
                Text(
                  S.current.quizSummary(
                    QuizConstants.questionCount,
                    QuizConstants.quizDuration.inMinutes,
                  ),
                  style: AppTextStyles.study(
                    size: Dimens.d15.responsive(),
                    color: colors.studyPrimarySoft,
                  ),
                ),
                AppSpacing.vertical(Dimens.d25.responsive()),
                AppPill(
                  text: S.current.multipleChoice,
                  minWidth: Dimens.d133.responsive(),
                  backgroundColor: colors.studyPrimaryDark,
                  textColor: colors.studySurface,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
