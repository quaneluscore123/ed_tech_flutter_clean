import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class CommonElevatedButton extends StatelessWidget {
  const CommonElevatedButton({
    required this.text,
    required this.onPressed,
    super.key,
  });

  static const _disabledOpacity = 0.5;

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(
          AppColors.current.primaryColor.withValues(
            alpha: onPressed == null ? _disabledOpacity : 1,
          ),
        ),
      ),
      child: Text(text, style: AppTextStyles.s14w400Primary()),
    );
  }
}
