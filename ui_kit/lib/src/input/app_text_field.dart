import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.title,
    this.hintText = '',
    this.controller,
    this.onChanged,
    this.onTap,
    this.keyboardType = TextInputType.text,
    super.key,
  });

  final String title;
  final String hintText;
  final void Function(String)? onChanged;
  final VoidCallback? onTap;
  final TextInputType keyboardType;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppMargin(
          bottom: Dimens.d8.responsive(),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: AppTextStyles.s14w400Secondary(),
            ),
          ),
        ),
        TextField(
          onTap: onTap,
          onChanged: onChanged,
          controller: controller,
          decoration: InputDecoration(hintText: hintText),
          keyboardType: keyboardType,
        ),
      ],
    );
  }
}
