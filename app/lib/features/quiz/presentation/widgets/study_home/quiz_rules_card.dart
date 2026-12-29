import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizRulesCard extends StatelessWidget {
  const QuizRulesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final rules = [
      S.current.ruleSingleAnswer,
      S.current.rulePassScore(QuizConstants.passScore, QuizConstants.maxScore),
      S.current.ruleAutoSubmit,
    ];

    return AppCard(
      padding: EdgeInsets.fromLTRB(
        Dimens.d18.responsive(),
        Dimens.d15.responsive(),
        Dimens.d18.responsive(),
        Dimens.d18.responsive(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.current.beforeStart,
            style: AppTextStyles.study(
              size: Dimens.d18.responsive(),
              weight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          for (final rule in rules)
            Padding(
              padding: EdgeInsets.only(top: Dimens.d17.responsive()),
              child: Row(
                children: [
                  Container(
                    width: Dimens.d20.responsive(),
                    height: Dimens.d20.responsive(),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.current.studyPrimarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(
                      type: AppIconType.check,
                      size: Dimens.d12.responsive(),
                      color: AppColors.current.studyPrimary,
                    ),
                  ),
                  AppSpacing.horizontal(Dimens.d10.responsive()),
                  Expanded(
                    child: Text(
                      rule,
                      style: AppTextStyles.study(size: Dimens.d14.responsive()),
                    ),
                  ),
                ],
              ),
            ),
          AppSpacing.vertical(Dimens.d8.responsive()),
        ],
      ),
    );
  }
}
