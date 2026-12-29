import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/study_home/study_home.dart';

@RoutePage()
class StudyHomePage extends StatefulWidget {
  const StudyHomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _StudyHomePageState();
  }
}

class _StudyHomePageState extends BasePageState<StudyHomePage, StudyHomeBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(const StudyHomePageInitiated());
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<StudyHomeBloc, StudyHomeState>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) => CommonScaffold(
        appBar: CommonAppBar.large(
          title: S.current.studyCorner,
          actions: [
            AppLink(
              text: S.current.history,
              size: Dimens.d15.responsive(),
              onPressed: () => navigator.push(const AppRouteInfo.quizHistory()),
            ),
          ],
        ),
        body: StudyHomeBody(
          state: state,
          onPrimaryPressed: () => bloc.add(const StudyHomePrimaryButtonPressed()),
          onAttemptPressed: (attempt) => navigator.push(AppRouteInfo.quizResult(attempt)),
        ),
      ),
    );
  }
}
