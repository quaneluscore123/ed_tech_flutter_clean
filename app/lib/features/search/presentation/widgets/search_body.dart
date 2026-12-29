import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

class SearchBody extends StatelessWidget {
  const SearchBody({required this.onLoginPressed, super.key});

  final VoidCallback onLoginPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CommonElevatedButton(text: S.current.login, onPressed: onLoginPressed),
    );
  }
}
