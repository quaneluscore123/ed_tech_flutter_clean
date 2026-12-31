import 'package:flutter/material.dart';

class AppMargin extends StatelessWidget {
  const AppMargin({
    required this.child,
    this.left = 0,
    this.top = 0,
    this.right = 0,
    this.bottom = 0,
    super.key,
  });

  const AppMargin.symmetric({
    required this.child,
    double horizontal = 0,
    double vertical = 0,
    super.key,
  })  : left = horizontal,
        top = vertical,
        right = horizontal,
        bottom = vertical;

  final Widget child;
  final double left;
  final double top;
  final double right;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: left,
        top: top,
        right: right,
        bottom: bottom,
      ),
      child: child,
    );
  }
}
