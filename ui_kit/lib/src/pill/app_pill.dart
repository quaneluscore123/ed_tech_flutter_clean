import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppPill extends StatelessWidget {
  const AppPill({
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.minWidth,
    this.onPressed,
    super.key,
  });

  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double? minWidth;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: Dimens.d28.responsive(),
        constraints: BoxConstraints(minWidth: minWidth ?? 0),
        padding: EdgeInsets.symmetric(horizontal: Dimens.d15.responsive()),
        decoration: ShapeDecoration(color: backgroundColor, shape: const StadiumBorder()),
        child: Center(
          widthFactor: 1,
          child: Text(
            text,
            style: AppTextStyles.study(
              size: Dimens.d13.responsive(),
              weight: FontWeight.w700,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
