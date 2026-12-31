import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizResultCell extends StatelessWidget {
  const QuizResultCell({
    required this.number,
    required this.status,
    required this.onPressed,
    super.key,
  });

  final int number;
  final QuizAnswerStatus status;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final color = switch (status) {
      QuizAnswerStatus.correct => colors.success,
      QuizAnswerStatus.wrong => colors.danger,
      QuizAnswerStatus.blank => colors.textMuted,
    };
    final backgroundColor = switch (status) {
      QuizAnswerStatus.correct => colors.successSoft,
      QuizAnswerStatus.wrong => colors.dangerSoft,
      QuizAnswerStatus.blank => colors.background,
    };

    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(Dimens.d14.responsive()),
            border: Border.all(color: colors.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppMargin(
                bottom: Dimens.d2.responsive(),
                child: Text(
                  '$number',
                  style: AppTextStyles.base(
                    size: Dimens.d17.responsive(),
                    weight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
              SizedBox(
                height: Dimens.d10.responsive(),
                child: Center(child: _buildMark(color)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMark(Color color) {
    return switch (status) {
      QuizAnswerStatus.correct => AppIcon(
          type: AppIconType.check,
          size: Dimens.d10.responsive(),
          color: color,
          strokeWidth: 1.8,
        ),
      QuizAnswerStatus.wrong => AppIcon(
          type: AppIconType.close,
          size: Dimens.d8.responsive(),
          color: color,
          strokeWidth: 1.8,
        ),
      QuizAnswerStatus.blank => Container(
          width: Dimens.d12.responsive(),
          height: Dimens.d2.responsive(),
          color: color,
        ),
    };
  }
}
