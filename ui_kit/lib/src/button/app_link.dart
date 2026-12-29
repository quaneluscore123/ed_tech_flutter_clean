import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppLink extends StatelessWidget {
  const AppLink({
    required this.text,
    required this.onPressed,
    this.size,
    super.key,
  });

  final String text;
  final VoidCallback onPressed;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: Dimens.d8.responsive()),
          child: Text(
            text,
            style: AppTextStyles.study(
              size: size ?? Dimens.d14.responsive(),
              weight: FontWeight.w700,
              color: AppColors.current.studyPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
