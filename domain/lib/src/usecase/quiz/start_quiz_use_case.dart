import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';

part 'start_quiz_use_case.freezed.dart';

@Injectable()
class StartQuizUseCase extends BaseFutureUseCase<StartQuizInput, StartQuizOutput> {
  const StartQuizUseCase(this._quizRepository);

  final QuizRepository _quizRepository;

  @protected
  @override
  Future<StartQuizOutput> buildUseCase(StartQuizInput input) async {
    final questions = await _quizRepository.getQuestions();
    final startedAt = DateTime.now();
    final session = QuizSession(
      id: '${startedAt.microsecondsSinceEpoch}',
      attemptNumber: (_quizRepository.overview.attempts.firstOrNull?.number ?? 0) + 1,
      questions: questions,
      answers: List.filled(questions.length, null),
      startedAt: startedAt,
      expiresAt: startedAt.add(QuizConstants.quizDuration),
    );
    await _quizRepository.startSession(session);

    return StartQuizOutput(session: session);
  }
}

@freezed
sealed class StartQuizInput extends BaseInput with _$StartQuizInput {
  const StartQuizInput._();
  const factory StartQuizInput() = _StartQuizInput;
}

@freezed
sealed class StartQuizOutput extends BaseOutput with _$StartQuizOutput {
  const StartQuizOutput._();
  const factory StartQuizOutput({
    required QuizSession session,
  }) = _StartQuizOutput;
}
