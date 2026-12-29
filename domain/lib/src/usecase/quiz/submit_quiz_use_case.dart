import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';

part 'submit_quiz_use_case.freezed.dart';

@Injectable()
class SubmitQuizUseCase extends BaseFutureUseCase<SubmitQuizInput, SubmitQuizOutput> {
  const SubmitQuizUseCase(this._quizRepository);

  final QuizRepository _quizRepository;

  @protected
  @override
  Future<SubmitQuizOutput> buildUseCase(SubmitQuizInput input) async {
    final session = _quizRepository.overview.session;
    if (session == null) {
      return const SubmitQuizOutput();
    }

    final now = DateTime.now();
    final isTimeUp = !now.isBefore(session.expiresAt);
    final attempt = QuizAttempt(
      sessionId: session.id,
      number: session.attemptNumber,
      questions: session.questions,
      answers: session.answers,
      startedAt: session.startedAt,
      submittedAt: isTimeUp ? session.expiresAt : now,
    );
    await _quizRepository.finishSession(attempt);

    return SubmitQuizOutput(attempt: attempt, isTimeUp: isTimeUp);
  }
}

@freezed
sealed class SubmitQuizInput extends BaseInput with _$SubmitQuizInput {
  const SubmitQuizInput._();
  const factory SubmitQuizInput() = _SubmitQuizInput;
}

@freezed
sealed class SubmitQuizOutput extends BaseOutput with _$SubmitQuizOutput {
  const SubmitQuizOutput._();
  const factory SubmitQuizOutput({
    QuizAttempt? attempt,
    @Default(false) bool isTimeUp,
  }) = _SubmitQuizOutput;
}
