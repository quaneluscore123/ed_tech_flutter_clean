import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppSegmentedProgress extends StatelessWidget {
  const AppSegmentedProgress({required this.segments, super.key});

  final List<bool> segments;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: Dimens.d5.responsive(),
      children: [
        for (var i = 0; i < segments.length; i++)
          Expanded(
            child: Container(
              height: Dimens.d6.responsive(),
              decoration: ShapeDecoration(
                color: segments[i] ? AppColors.current.primary : AppColors.current.track,
                shape: const StadiumBorder(),
              ),
            ),
          ),
      ],
    );
  }
}
