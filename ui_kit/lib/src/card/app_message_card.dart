import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppMessageCard extends StatelessWidget {
  const AppMessageCard({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: Dimens.d18.responsive(),
        vertical: Dimens.d40.responsive(),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyles.study(
          size: Dimens.d15.responsive(),
          color: AppColors.current.studyMuted,
        ),
      ),
    );
  }
}
