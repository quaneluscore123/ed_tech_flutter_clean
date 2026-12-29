import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/quiz_result/quiz_result.dart';

@RoutePage()
class QuizResultPage extends StatefulWidget {
  const QuizResultPage({
    required this.attempt,
    this.isTimeUp = false,
    super.key,
  });

  final QuizAttempt attempt;
  final bool isTimeUp;

  @override
  State<StatefulWidget> createState() {
    return _QuizResultPageState();
  }
}

class _QuizResultPageState extends BasePageState<QuizResultPage, QuizResultBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(QuizResultPageInitiated(attempt: widget.attempt, isTimeUp: widget.isTimeUp));
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<QuizResultBloc, QuizResultState>(
      buildWhen: (previous, current) => previous.attempt != current.attempt,
      builder: (context, state) {
        final attempt = state.attempt ?? widget.attempt;

        return CommonScaffold(
          appBar: CommonAppBar(title: S.current.quizResult),
          body: QuizResultBody(
            attempt: attempt,
            onReviewPressed: () => navigator.push(AppRouteInfo.quizReview(attempt)),
            onPracticePressed: () => navigator.push(AppRouteInfo.quizPractice(attempt)),
            onQuestionPressed: (index) => navigator.push(
              AppRouteInfo.quizReview(attempt, initialIndex: index),
            ),
          ),
        );
      },
    );
  }
}
