import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';

enum QuizOptionStatus { idle, selected, correct, wrong }

class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    required this.index,
    required this.text,
    required this.status,
    this.onPressed,
    super.key,
  });

  final int index;
  final String text;
  final QuizOptionStatus status;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final isIdle = status == QuizOptionStatus.idle;
    final accentColor = switch (status) {
      QuizOptionStatus.idle => colors.border,
      QuizOptionStatus.selected => colors.primary,
      QuizOptionStatus.correct => colors.success,
      QuizOptionStatus.wrong => colors.danger,
    };
    final backgroundColor = switch (status) {
      QuizOptionStatus.idle => colors.surface,
      QuizOptionStatus.selected => colors.primarySoft,
      QuizOptionStatus.correct => colors.successSoft,
      QuizOptionStatus.wrong => colors.dangerSoft,
    };

    return Semantics(
      button: onPressed != null,
      selected: !isIdle,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          constraints: BoxConstraints(minHeight: Dimens.d65.responsive()),
          padding: EdgeInsets.symmetric(
            horizontal: Dimens.d14.responsive(),
            vertical: Dimens.d12.responsive(),
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
            border: Border.all(
              color: accentColor,
              width: isIdle ? 1 : 1.5,
              strokeAlign: BorderSide.strokeAlignCenter,
            ),
          ),
          child: Row(
            children: [
              AppMargin(
                right: Dimens.d15.responsive(),
                child: Container(
                  width: Dimens.d36.responsive(),
                  height: Dimens.d36.responsive(),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isIdle ? colors.background : accentColor,
                    borderRadius: BorderRadius.circular(Dimens.d10.responsive()),
                  ),
                  child: Text(
                    QuizFormat.letter(index),
                    style: AppTextStyles.base(
                      size: Dimens.d16.responsive(),
                      weight: FontWeight.w700,
                      color: isIdle ? colors.textMuted : colors.surface,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  text,
                  style: AppTextStyles.base(
                    size: Dimens.d17.responsive(),
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              AppMargin(
                left: Dimens.d12.responsive(),
                child: SizedBox(
                  width: Dimens.d34.responsive(),
                  child: Center(child: _buildMark(accentColor)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMark(Color color) {
    if (status == QuizOptionStatus.idle) {
      return Container(
        width: Dimens.d22.responsive(),
        height: Dimens.d22.responsive(),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.current.outline, width: 1.5),
        ),
      );
    }

    return AppIcon(
      type: status == QuizOptionStatus.wrong ? AppIconType.close : AppIconType.check,
      size: status == QuizOptionStatus.wrong ? Dimens.d18.responsive() : Dimens.d24.responsive(),
      color: color,
      strokeWidth: 2.2,
    );
  }
}
