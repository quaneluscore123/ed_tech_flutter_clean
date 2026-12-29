import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';

class QuizQuestionView extends StatelessWidget {
  const QuizQuestionView({
    required this.question,
    required this.statusOf,
    this.onOptionPressed,
    super.key,
  });

  final QuizQuestion question;
  final QuizOptionStatus Function(int index) statusOf;
  final ValueChanged<int>? onOptionPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          question.content,
          style: AppTextStyles.study(
            size: Dimens.d21.responsive(),
            weight: FontWeight.w700,
            height: 1.38,
          ),
        ),
        AppSpacing.vertical(Dimens.d32.responsive()),
        for (var i = 0; i < question.options.length; i++) ...[
          if (i > 0) AppSpacing.vertical(Dimens.d13.responsive()),
          QuizOptionTile(
            index: i,
            text: question.options[i],
            status: statusOf(i),
            onPressed: onOptionPressed == null ? null : () => onOptionPressed!(i),
          ),
        ],
      ],
    );
  }
}
