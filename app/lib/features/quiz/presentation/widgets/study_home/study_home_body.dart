import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';
import '../../bloc/study_home/study_home.dart';

class StudyHomeBody extends StatelessWidget {
  const StudyHomeBody({
    required this.state,
    required this.onPrimaryPressed,
    required this.onAttemptPressed,
    super.key,
  });

  final StudyHomeState state;
  final VoidCallback onPrimaryPressed;
  final ValueChanged<QuizAttempt> onAttemptPressed;

  @override
  Widget build(BuildContext context) {
    final session = state.overview.session;
    final recentAttempts =
        state.overview.attempts.take(QuizConstants.recentAttemptCount).toList(growable: false);

    return AppPageBody(
      bottom: AppButton(
        text: _primaryButtonText,
        onPressed: state.isPrimaryButtonEnabled ? onPrimaryPressed : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppMargin(
            bottom: Dimens.d18.responsive(),
            child: const SubjectHero(),
          ),
          if (session != null)
            QuizResumeCard(session: session, remainingSeconds: state.remainingSeconds)
          else if (state.loadError != StudyHomeLoadError.none)
            QuizLoadErrorCard(loadError: state.loadError)
          else
            const QuizRulesCard(),
          if (recentAttempts.isNotEmpty) ...[
            AppMargin(
              top: Dimens.d20.responsive(),
              bottom: Dimens.d12.responsive(),
              child: AppSectionTitle(text: S.current.recentResults),
            ),
          ],
          for (final attempt in recentAttempts)
            AppMargin(
              bottom: Dimens.d9.responsive(),
              child: QuizAttemptTile(
                attempt: attempt,
                onPressed: () => onAttemptPressed(attempt),
              ),
            ),
        ],
      ),
    );
  }

  String get _primaryButtonText {
    if (state.isStarting) {
      return S.current.loadingQuiz;
    }
    if (state.overview.session != null) {
      return S.current.continueQuiz;
    }
    if (state.retrySeconds > 0) {
      return S.current.retryInSeconds(state.retrySeconds);
    }

    return state.loadError == StudyHomeLoadError.none ? S.current.startQuiz : S.current.tryAgain;
  }
}
