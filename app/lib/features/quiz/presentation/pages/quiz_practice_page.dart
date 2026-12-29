import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/quiz_practice/quiz_practice.dart';

@RoutePage()
class QuizPracticePage extends StatefulWidget {
  const QuizPracticePage({
    required this.attempt,
    super.key,
  });

  final QuizAttempt attempt;

  @override
  State<StatefulWidget> createState() {
    return _QuizPracticePageState();
  }
}

class _QuizPracticePageState extends BasePageState<QuizPracticePage, QuizPracticeBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(QuizPracticePageInitiated(attempt: widget.attempt));
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<QuizPracticeBloc, QuizPracticeState>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) => CommonScaffold(
        appBar: CommonAppBar(title: S.current.practiceAgain),
        body: QuizPracticeBody(
          state: state,
          onOptionPressed: (index) => bloc.add(QuizPracticeOptionSelected(index: index)),
          onNextPressed: () => bloc.add(const QuizPracticeNextPressed()),
          onFinishPressed: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}
