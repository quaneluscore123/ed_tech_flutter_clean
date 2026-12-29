import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class ItemDetailBody extends StatelessWidget {
  const ItemDetailBody({required this.user, super.key});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(user.toString(), style: AppTextStyles.s14w400Primary()),
    );
  }
}
