import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';
import '../../bloc/study_home/study_home.dart';

class QuizLoadErrorCard extends StatelessWidget {
  const QuizLoadErrorCard({required this.loadError, super.key});

  final StudyHomeLoadError loadError;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final reason = loadError == StudyHomeLoadError.tooManyRequests
        ? S.current.tooManyRequests
        : S.current.checkConnection;

    return AppCard(
      child: Column(
        children: [
          AppMargin(
            top: Dimens.d6.responsive(),
            bottom: Dimens.d14.responsive(),
            child: Container(
              width: Dimens.d52.responsive(),
              height: Dimens.d52.responsive(),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: colors.warningSoft, shape: BoxShape.circle),
              child: Assets.images.exclaIcon.svg(height: Dimens.d29.responsive()),
            ),
          ),
          AppMargin(
            bottom: Dimens.d8.responsive(),
            child: Text(
              S.current.quizLoadFailed,
              textAlign: TextAlign.center,
              style: AppTextStyles.base(
                size: Dimens.d20.responsive(),
                weight: FontWeight.w700,
              ),
            ),
          ),
          AppMargin(
            bottom: Dimens.d20.responsive(),
            child: Text(
              '$reason\n${S.current.timeNotStarted}',
              textAlign: TextAlign.center,
              style: AppTextStyles.base(
                size: Dimens.d15.responsive(),
                color: colors.textMuted,
                height: 1.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
