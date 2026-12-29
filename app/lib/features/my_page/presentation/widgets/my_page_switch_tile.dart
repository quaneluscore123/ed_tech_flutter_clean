import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class MyPageSwitchTile extends StatelessWidget {
  const MyPageSwitchTile({
    required this.title,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      title: Text(title, style: AppTextStyles.s14w400Primary()),
      tileColor: AppColors.current.primaryColor,
      value: value,
      onChanged: onChanged,
    );
  }
}
