import 'package:flutter/material.dart';

import '../../ui_kit.dart';

enum AppButtonType { primary, soft }

class AppButton extends StatelessWidget {
  const AppButton({
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    super.key,
  });

  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final isPrimary = type == AppButtonType.primary;

    return SizedBox(
      width: double.infinity,
      height: Dimens.d52.responsive(),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: isPrimary ? colors.primary : colors.primarySoft,
          foregroundColor: isPrimary ? colors.surface : colors.primary,
          disabledBackgroundColor: isPrimary ? colors.disabled : colors.disabledSoft,
          disabledForegroundColor: isPrimary ? colors.textMuted : colors.disabledText,
          padding: EdgeInsets.symmetric(horizontal: Dimens.d8.responsive()),
          textStyle: AppTextStyles.base(
            size: Dimens.d16.responsive(),
            weight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimens.d14.responsive()),
          ),
        ),
        child: FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1)),
      ),
    );
  }
}
