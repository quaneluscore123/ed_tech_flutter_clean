import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizNavigationButtons extends StatelessWidget {
  const QuizNavigationButtons({
    required this.previousText,
    required this.nextText,
    required this.onPreviousPressed,
    required this.onNextPressed,
    super.key,
  });

  static const _previousFlex = 148;
  static const _nextFlex = 189;

  final String previousText;
  final String nextText;
  final VoidCallback? onPreviousPressed;
  final VoidCallback? onNextPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: _previousFlex,
          child: AppButton(
            text: previousText,
            type: AppButtonType.soft,
            onPressed: onPreviousPressed,
          ),
        ),
        AppSpacing.horizontal(Dimens.d13.responsive()),
        Expanded(
          flex: _nextFlex,
          child: AppButton(text: nextText, onPressed: onNextPressed),
        ),
      ],
    );
  }
}
