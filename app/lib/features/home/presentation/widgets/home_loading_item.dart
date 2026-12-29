import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class HomeLoadingItem extends StatelessWidget {
  const HomeLoadingItem({super.key});

  @override
  Widget build(BuildContext context) {
    return RounedRectangleShimmer(
      width: double.infinity,
      height: Dimens.d60.responsive(),
    );
  }
}
