import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizQuestionHeader extends StatelessWidget {
  const QuizQuestionHeader({required this.session, required this.onFlagPressed, super.key});

  final QuizSession session;
  final VoidCallback onFlagPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final isFlagged = session.isCurrentFlagged;

    return Row(
      children: [
        Expanded(
          child: Text(
            S.current.questionOfTotal(session.currentIndex + 1, session.questions.length),
            style: AppTextStyles.base(
              size: Dimens.d18.responsive(),
              weight: FontWeight.w700,
            ),
          ),
        ),
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onFlagPressed,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Dimens.d14.responsive(),
                vertical: Dimens.d8.responsive(),
              ),
              child: Row(
                children: [
                  AppMargin(
                    right: Dimens.d5.responsive(),
                    child: Assets.images.saveIcon.svg(
                      height: Dimens.d20.responsive(),
                      colorFilter:
                          isFlagged ? null : ColorFilter.mode(colors.outline, BlendMode.srcIn),
                    ),
                  ),
                  Text(
                    isFlagged ? S.current.flagged : S.current.flag,
                    style: AppTextStyles.base(
                      size: Dimens.d14.responsive(),
                      weight: FontWeight.w700,
                      color: isFlagged ? colors.warning : colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
