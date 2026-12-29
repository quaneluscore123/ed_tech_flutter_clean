import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizQuestionGrid extends StatelessWidget {
  const QuizQuestionGrid({required this.itemCount, required this.itemBuilder, super.key});

  static const _crossAxisCount = 5;

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _crossAxisCount,
        mainAxisExtent: Dimens.d55.responsive(),
        mainAxisSpacing: Dimens.d15.responsive(),
        crossAxisSpacing: Dimens.d10.responsive(),
      ),
      itemBuilder: itemBuilder,
    );
  }
}
