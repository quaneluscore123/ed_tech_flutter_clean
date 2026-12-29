import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/quiz_history/quiz_history.dart';

@RoutePage()
class QuizHistoryPage extends StatefulWidget {
  const QuizHistoryPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuizHistoryPageState();
  }
}

class _QuizHistoryPageState extends BasePageState<QuizHistoryPage, QuizHistoryBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(const QuizHistoryPageInitiated());
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<QuizHistoryBloc, QuizHistoryState>(
      buildWhen: (previous, current) => previous.attempts != current.attempts,
      builder: (context, state) => CommonScaffold(
        appBar: CommonAppBar(title: S.current.practiceHistory),
        body: QuizHistoryBody(
          attempts: state.attempts,
          onAttemptPressed: (attempt) => navigator.push(AppRouteInfo.quizResult(attempt)),
        ),
      ),
    );
  }
}
