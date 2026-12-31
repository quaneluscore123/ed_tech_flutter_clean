import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizTimer extends StatelessWidget {
  const QuizTimer({required this.remainingSeconds, required this.isLowTime, super.key});

  final int remainingSeconds;
  final bool isLowTime;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final color = isLowTime ? colors.danger : colors.primary;

    return Container(
      width: Dimens.d110.responsive(),
      height: Dimens.d42.responsive(),
      decoration: ShapeDecoration(
        color: isLowTime ? colors.dangerSoft : colors.primarySoft,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppMargin(
            right: Dimens.d7.responsive(),
            child: AppIcon(
              type: AppIconType.clock,
              size: Dimens.d22.responsive(),
              color: color,
              strokeWidth: 1.8,
            ),
          ),
          Text(
            QuizFormat.clock(remainingSeconds),
            style: AppTextStyles.base(
              size: Dimens.d19.responsive(),
              weight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
