import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppPageBody extends StatelessWidget {
  const AppPageBody({required this.child, this.bottom, super.key});

  final Widget child;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final horizontal = Dimens.d20.responsive();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(horizontal, 0, horizontal, Dimens.d16.responsive()),
              child: child,
            ),
          ),
          if (bottom != null)
            Padding(
              padding: EdgeInsets.fromLTRB(horizontal, 0, horizontal, Dimens.d9.responsive()),
              child: bottom,
            ),
        ],
      ),
    );
  }
}
