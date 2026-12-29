import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';

class HomeUserTile extends StatelessWidget {
  const HomeUserTile({
    required this.user,
    required this.isLoading,
    required this.onPressed,
    super.key,
  });

  final User user;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimens.d8.responsive(),
        vertical: Dimens.d4.responsive(),
      ),
      child: ShimmerLoading(
        isLoading: isLoading,
        loadingWidget: const HomeLoadingItem(),
        child: GestureDetector(
          onTap: onPressed,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.current.primaryColor,
              borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
            ),
            width: double.infinity,
            height: Dimens.d60.responsive(),
            child: Text(user.email, style: AppTextStyles.s14w400Primary()),
          ),
        ),
      ),
    );
  }
}
