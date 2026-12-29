import 'package:flutter/material.dart';

import '../../ui_kit.dart';
import '../generated/assets.gen.dart';

enum LeadingIcon { back, close, none }

enum _CommonAppBarType { normal, large, primary }

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  CommonAppBar({
    this.title,
    this.titleWidget,
    this.leadingIcon = LeadingIcon.back,
    this.onLeadingPressed,
    this.actions = const [],
    super.key,
  })  : _type = _CommonAppBarType.normal,
        preferredSize = Size.fromHeight(Dimens.d64.responsive());

  CommonAppBar.large({
    required String this.title,
    this.actions = const [],
    super.key,
  })  : _type = _CommonAppBarType.large,
        titleWidget = null,
        leadingIcon = LeadingIcon.none,
        onLeadingPressed = null,
        preferredSize = Size.fromHeight(Dimens.d76.responsive());

  CommonAppBar.primary({
    required String this.title,
    this.leadingIcon = LeadingIcon.back,
    this.onLeadingPressed,
    this.actions = const [],
    super.key,
  })  : _type = _CommonAppBarType.primary,
        titleWidget = null,
        preferredSize = Size.fromHeight(Dimens.d56.responsive());

  final String? title;
  final Widget? titleWidget;
  final LeadingIcon leadingIcon;
  final VoidCallback? onLeadingPressed;
  final List<Widget> actions;
  final _CommonAppBarType _type;

  @override
  final Size preferredSize;

  @override
  Widget build(BuildContext context) {
    return switch (_type) {
      _CommonAppBarType.normal => _buildStudyAppBar(context),
      _CommonAppBarType.large => _buildStudyAppBar(context),
      _CommonAppBarType.primary => _buildPrimaryAppBar(context),
    };
  }

  Widget _buildStudyAppBar(BuildContext context) {
    final isLarge = _type == _CommonAppBarType.large;
    final horizontal = Dimens.d20.responsive();
    final bottom = isLarge ? Dimens.d8.responsive() : 0.0;
    final textStyle = Theme.of(context).textTheme.bodyMedium;

    return AppBar(
      toolbarHeight: preferredSize.height,
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.current.studyBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: AppColors.current.studySystemUiOverlayStyle,
      toolbarTextStyle: textStyle,
      titleTextStyle: textStyle,
      titleSpacing: isLarge ? horizontal : 0,
      centerTitle: !isLarge,
      leadingWidth: horizontal + Dimens.d44.responsive(),
      leading: leadingIcon == LeadingIcon.none
          ? null
          : Padding(
              padding: EdgeInsets.only(left: horizontal),
              child: Center(
                child: AppBackButton(icon: leadingIcon, onPressed: onLeadingPressed),
              ),
            ),
      title: Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: titleWidget ??
            Text(
              title ?? '',
              style: AppTextStyles.study(
                size: isLarge ? Dimens.d29.responsive() : Dimens.d20.responsive(),
                weight: FontWeight.w700,
              ),
            ),
      ),
      actionsPadding: EdgeInsets.only(right: horizontal, bottom: bottom),
      actions: actions,
    );
  }

  Widget _buildPrimaryAppBar(BuildContext context) {
    return AppBar(
      toolbarHeight: preferredSize.height,
      backgroundColor: AppColors.current.primaryColor,
      centerTitle: true,
      leading: leadingIcon == LeadingIcon.none
          ? null
          : GestureDetector(
              onTap: onLeadingPressed ?? () => Navigator.of(context).maybePop(),
              child: Padding(
                padding: EdgeInsets.only(left: Dimens.d16.responsive()),
                child: (leadingIcon == LeadingIcon.close
                        ? Assets.images.iconClose
                        : Assets.images.iconBack)
                    .svg(
                  colorFilter: ColorFilter.mode(AppColors.current.secondaryColor, BlendMode.srcIn),
                  width: Dimens.d24.responsive(),
                  height: Dimens.d24.responsive(),
                ),
              ),
            ),
      title: Text(title ?? '', style: AppTextStyles.s14w400Primary()),
      actions: actions,
    );
  }
}
