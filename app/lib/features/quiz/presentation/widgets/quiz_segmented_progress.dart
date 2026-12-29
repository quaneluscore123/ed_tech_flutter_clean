import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizSegmentedProgress extends StatelessWidget {
  const QuizSegmentedProgress({required this.segments, super.key});

  final List<bool> segments;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < segments.length; i++) ...[
          if (i > 0) AppSpacing.horizontal(Dimens.d5.responsive()),
          Expanded(
            child: Container(
              height: Dimens.d6.responsive(),
              decoration: ShapeDecoration(
                color: segments[i] ? AppColors.current.studyPrimary : AppColors.current.studyTrack,
                shape: const StadiumBorder(),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
