import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppCard extends StatelessWidget {
  const AppCard({required this.child, this.padding, super.key});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsets.all(Dimens.d18.responsive()),
      decoration: BoxDecoration(
        color: AppColors.current.surface,
        borderRadius: BorderRadius.circular(Dimens.d20.responsive()),
        border: Border.all(color: AppColors.current.border),
      ),
      child: child,
    );
  }
}
