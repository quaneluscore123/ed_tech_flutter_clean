import 'package:flutter/material.dart';
import 'package:resources/resources.dart';

import '../../ui_kit.dart';

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    required this.title,
    required this.child,
    required this.bottom,
    super.key,
  });

  final String title;
  final Widget child;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;
    final horizontal = Dimens.d20.responsive();

    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(Dimens.d28.responsive())),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppMargin(
              top: Dimens.d12.responsive(),
              bottom: Dimens.d14.responsive(),
              child: Center(
                child: Container(
                  width: Dimens.d44.responsive(),
                  height: Dimens.d5.responsive(),
                  decoration: ShapeDecoration(
                    color: colors.track,
                    shape: const StadiumBorder(),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: horizontal, right: Dimens.d22.responsive()),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.base(
                        size: Dimens.d22.responsive(),
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Semantics(
                    button: true,
                    label: S.current.close,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Navigator.of(context).pop(),
                      child: SizedBox(
                        width: Dimens.d44.responsive(),
                        height: Dimens.d44.responsive(),
                        child: Center(
                          child: AppIcon(
                            type: AppIconType.close,
                            size: Dimens.d22.responsive(),
                            color: colors.textMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: horizontal),
                child: child,
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                horizontal,
                0,
                horizontal,
                Dimens.d9.responsive(),
              ),
              child: bottom,
            ),
          ],
        ),
      ),
    );
  }
}
