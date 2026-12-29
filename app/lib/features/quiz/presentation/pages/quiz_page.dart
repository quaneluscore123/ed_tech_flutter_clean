import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app.dart';
import '../bloc/quiz/quiz.dart';

@RoutePage()
class QuizPage extends StatefulWidget {
  const QuizPage({
    required this.session,
    super.key,
  });

  final QuizSession session;

  @override
  State<StatefulWidget> createState() {
    return _QuizPageState();
  }
}

class _QuizPageState extends BasePageState<QuizPage, QuizBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(QuizPageInitiated(session: widget.session));
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<QuizBloc, QuizState>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        final session = state.session ?? widget.session;
        final isLowTime = state.session != null && state.isLowTime;

        return CommonScaffold(
          appBar: CommonAppBar(
            titleWidget: QuizTimer(
              remainingSeconds: state.remainingSeconds,
              isLowTime: isLowTime,
            ),
            actions: [
              AppLink(
                text: S.current.submitQuiz,
                size: Dimens.d16.responsive(),
                onPressed: () => _openSubmitSheet(session),
              ),
            ],
          ),
          body: QuizBody(
            key: ValueKey(session.currentIndex),
            session: session,
            isLowTime: isLowTime,
            onQuestionOpened: _openQuestion,
            onQuestionListPressed: () => _openQuestionListSheet(session),
            onFlagPressed: () => bloc.add(const QuizFlagToggled()),
            onOptionPressed: (index) => bloc.add(QuizOptionSelected(index: index)),
            onClearPressed: () => bloc.add(const QuizAnswerCleared()),
            onSubmitPressed: () => _openSubmitSheet(session),
          ),
        );
      },
    );
  }

  void _openQuestion(int index) => bloc.add(QuizQuestionOpened(index: index));

  Future<void> _openQuestionListSheet(QuizSession session) async {
    final action = await _showSheet(AppPopupInfo.quizQuestionList(session));
    if (!mounted) {
      return;
    }

    switch (action) {
      case QuizSheetQuestionSelected(:final index):
        _openQuestion(index);
        break;
      case QuizSheetSubmitted():
        await _openSubmitSheet(session);
        break;
      case null:
        break;
    }
  }

  Future<void> _openSubmitSheet(QuizSession session) async {
    final action = await _showSheet(AppPopupInfo.quizSubmitConfirmation(session));
    if (!mounted) {
      return;
    }

    switch (action) {
      case QuizSheetQuestionSelected(:final index):
        _openQuestion(index);
        break;
      case QuizSheetSubmitted():
        bloc.add(const QuizSubmitted());
        break;
      case null:
        break;
    }
  }

  Future<QuizSheetAction?> _showSheet(AppPopupInfo popupInfo) {
    return navigator.showModalBottomSheet<QuizSheetAction>(
      popupInfo,
      isScrollControlled: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.current.studyBarrier,
    );
  }
}
