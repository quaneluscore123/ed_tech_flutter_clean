import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';

class MyPageBody extends StatelessWidget {
  const MyPageBody({
    required this.onDarkThemeChanged,
    required this.onJapaneseChanged,
    required this.onLogoutPressed,
    super.key,
  });

  final ValueChanged<bool> onDarkThemeChanged;
  final ValueChanged<bool> onJapaneseChanged;
  final VoidCallback onLogoutPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            BlocBuilder<AppBloc, AppState>(
              buildWhen: (previous, current) => previous.isDarkTheme != current.isDarkTheme,
              builder: (_, state) => MyPageSwitchTile(
                title: S.current.darkTheme,
                value: state.isDarkTheme,
                onChanged: onDarkThemeChanged,
              ),
            ),
            AppMargin(
              bottom: Dimens.d15.responsive(),
              child: BlocBuilder<AppBloc, AppState>(
                buildWhen: (previous, current) => previous.languageCode != current.languageCode,
                builder: (_, state) => MyPageSwitchTile(
                  title: S.current.japanese,
                  value: state.languageCode == LanguageCode.ja,
                  onChanged: onJapaneseChanged,
                ),
              ),
            ),
            CommonElevatedButton(text: S.current.logout, onPressed: onLogoutPressed),
          ],
        ),
      ),
    );
  }
}
