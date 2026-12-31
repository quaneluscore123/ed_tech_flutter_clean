import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppStatCard extends StatelessWidget {
  const AppStatCard({
    required this.value,
    required this.label,
    required this.color,
    required this.backgroundColor,
    super.key,
  });

  final int value;
  final String label;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Dimens.d85.responsive(),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppMargin(
            bottom: Dimens.d5.responsive(),
            child: Text(
              '$value',
              style: AppTextStyles.base(
                size: Dimens.d24.responsive(),
                weight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
          Text(
            label,
            style: AppTextStyles.base(
              size: Dimens.d13.responsive(),
              weight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
