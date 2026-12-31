import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../bloc/login.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({
    required this.onEmailChanged,
    required this.onPasswordChanged,
    required this.onLoginPressed,
    required this.onFakeLoginPressed,
    super.key,
  });

  final ValueChanged<String> onEmailChanged;
  final ValueChanged<String> onPasswordChanged;
  final VoidCallback onLoginPressed;
  final VoidCallback onFakeLoginPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(Dimens.d16.responsive()),
        child: Column(
          children: [
            AppMargin(
              bottom: Dimens.d24.responsive(),
              child: AppTextField(
                title: S.current.email,
                hintText: S.current.email,
                onChanged: onEmailChanged,
                keyboardType: TextInputType.emailAddress,
              ),
            ),
            AppMargin(
              bottom: Dimens.d15.responsive(),
              child: AppTextField(
                title: S.current.password,
                hintText: S.current.password,
                onChanged: onPasswordChanged,
                keyboardType: TextInputType.visiblePassword,
              ),
            ),
            BlocBuilder<LoginBloc, LoginState>(
              buildWhen: (previous, current) => previous.onPageError != current.onPageError,
              builder: (_, state) => Text(
                state.onPageError,
                style: AppTextStyles.s14w400Secondary(),
              ),
            ),
            AppMargin(
              bottom: Dimens.d15.responsive(),
              child: BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (previous, current) =>
                    previous.isLoginButtonEnabled != current.isLoginButtonEnabled,
                builder: (_, state) => CommonElevatedButton(
                  text: S.current.login,
                  onPressed: state.isLoginButtonEnabled ? onLoginPressed : null,
                ),
              ),
            ),
            CommonElevatedButton(text: S.current.fakeLogin, onPressed: onFakeLoginPressed),
          ],
        ),
      ),
    );
  }
}
