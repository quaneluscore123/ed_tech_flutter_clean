import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppLegend extends StatelessWidget {
  const AppLegend({required this.color, required this.text, super.key});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppMargin(
          right: Dimens.d6.responsive(),
          child: Container(
            width: Dimens.d12.responsive(),
            height: Dimens.d12.responsive(),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(Dimens.d3.responsive()),
            ),
          ),
        ),
        Text(
          text,
          style: AppTextStyles.base(
            size: Dimens.d13.responsive(),
            color: AppColors.current.textMuted,
          ),
        ),
      ],
    );
  }
}
