import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/quiz_review/quiz_review.dart';

@RoutePage()
class QuizReviewPage extends StatefulWidget {
  const QuizReviewPage({
    required this.attempt,
    this.initialIndex,
    super.key,
  });

  final QuizAttempt attempt;
  final int? initialIndex;

  @override
  State<StatefulWidget> createState() {
    return _QuizReviewPageState();
  }
}

class _QuizReviewPageState extends BasePageState<QuizReviewPage, QuizReviewBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(QuizReviewPageInitiated(
      attempt: widget.attempt,
      initialIndex: widget.initialIndex,
    ));
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<QuizReviewBloc, QuizReviewState>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) => CommonScaffold(
        appBar: CommonAppBar(title: S.current.reviewQuiz),
        body: QuizReviewBody(
          attempt: state.attempt ?? widget.attempt,
          filter: state.filter,
          position: state.position,
          onFilterSelected: (filter) => bloc.add(QuizReviewFilterSelected(filter: filter)),
          onPreviousPressed: () => bloc.add(const QuizReviewPreviousPressed()),
          onNextPressed: () => bloc.add(const QuizReviewNextPressed()),
        ),
      ),
    );
  }
}
