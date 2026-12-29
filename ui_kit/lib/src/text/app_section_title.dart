import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppSectionTitle extends StatelessWidget {
  const AppSectionTitle({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.study(
        size: Dimens.d19.responsive(),
        weight: FontWeight.w700,
      ),
    );
  }
}
