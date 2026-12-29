import 'package:flutter/material.dart';
import 'package:resources/resources.dart';

import '../../ui_kit.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({
    this.icon = LeadingIcon.back,
    this.onPressed,
    super.key,
  });

  final LeadingIcon icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isClose = icon == LeadingIcon.close;

    return Semantics(
      button: true,
      label: isClose ? S.current.close : S.current.back,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed ?? () => Navigator.of(context).maybePop(),
        child: SizedBox(
          width: Dimens.d44.responsive(),
          height: Dimens.d44.responsive(),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: Dimens.d3.responsive()),
              child: AppIcon(
                type: isClose ? AppIconType.close : AppIconType.back,
                size: Dimens.d24.responsive(),
                color: AppColors.current.studyInk,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
