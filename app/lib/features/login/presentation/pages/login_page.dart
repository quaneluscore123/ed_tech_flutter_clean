import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/login.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _LoginPageState();
  }
}

class _LoginPageState extends BasePageState<LoginPage, LoginBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold.themed(
      hideKeyboardWhenTouchOutside: true,
      appBar: CommonAppBar.primary(
        title: S.current.login,
        leadingIcon: navigator.canPopSelfOrChildren ? LeadingIcon.close : LeadingIcon.none,
        onLeadingPressed: navigator.pop,
      ),
      body: LoginBody(
        onEmailChanged: (email) => bloc.add(EmailTextFieldChanged(email: email)),
        onPasswordChanged: (password) => bloc.add(PasswordTextFieldChanged(password: password)),
        onLoginPressed: () => bloc.add(const LoginButtonPressed()),
        onFakeLoginPressed: () => bloc.add(const FakeLoginButtonPressed()),
      ),
    );
  }
}
