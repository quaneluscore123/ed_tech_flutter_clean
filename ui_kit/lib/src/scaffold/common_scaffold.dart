import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared/shared.dart';

import '../../ui_kit.dart';

class CommonScaffold extends StatelessWidget {
  const CommonScaffold({
    required this.body,
    this.appBar,
    this.floatingActionButton,
    this.drawer,
    this.hideKeyboardWhenTouchOutside = false,
    super.key,
  }) : _useThemeColors = false;

  const CommonScaffold.themed({
    required this.body,
    this.appBar,
    this.floatingActionButton,
    this.drawer,
    this.hideKeyboardWhenTouchOutside = false,
    super.key,
  }) : _useThemeColors = true;

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? drawer;
  final Widget? floatingActionButton;
  final bool hideKeyboardWhenTouchOutside;
  final bool _useThemeColors;

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      backgroundColor: _useThemeColors ? null : AppColors.current.studyBackground,
      body: body,
      appBar: appBar,
      drawer: drawer,
      floatingActionButton: floatingActionButton,
    );
    final content = hideKeyboardWhenTouchOutside
        ? GestureDetector(
            onTap: () => ViewUtils.hideKeyboard(context),
            child: scaffold,
          )
        : scaffold;

    return _useThemeColors
        ? content
        : AnnotatedRegion<SystemUiOverlayStyle>(
            value: AppColors.current.studySystemUiOverlayStyle,
            child: content,
          );
  }
}
