import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/my_page.dart';

@RoutePage(name: 'MyPageRoute')
class MyPagePage extends StatefulWidget {
  const MyPagePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyPagePageState();
  }
}

class _MyPagePageState extends BasePageState<MyPagePage, MyPageBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold.themed(
      body: MyPageBody(
        onDarkThemeChanged: (isDarkTheme) => appBloc.add(AppThemeChanged(isDarkTheme: isDarkTheme)),
        onJapaneseChanged: (isJa) => appBloc.add(
          AppLanguageChanged(languageCode: isJa ? LanguageCode.ja : LanguageCode.en),
        ),
        onLogoutPressed: () => bloc.add(const LogoutButtonPressed()),
      ),
    );
  }
}
