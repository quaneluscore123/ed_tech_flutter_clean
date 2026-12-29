import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';

part 'save_quiz_session_use_case.freezed.dart';

@Injectable()
class SaveQuizSessionUseCase
    extends BaseFutureUseCase<SaveQuizSessionInput, SaveQuizSessionOutput> {
  const SaveQuizSessionUseCase(this._quizRepository);

  final QuizRepository _quizRepository;

  @protected
  @override
  Future<SaveQuizSessionOutput> buildUseCase(SaveQuizSessionInput input) async {
    await _quizRepository.saveSession(input.session);

    return const SaveQuizSessionOutput();
  }
}

@freezed
sealed class SaveQuizSessionInput extends BaseInput with _$SaveQuizSessionInput {
  const SaveQuizSessionInput._();
  const factory SaveQuizSessionInput({
    required QuizSession session,
  }) = _SaveQuizSessionInput;
}

@freezed
sealed class SaveQuizSessionOutput extends BaseOutput with _$SaveQuizSessionOutput {
  const SaveQuizSessionOutput._();
  const factory SaveQuizSessionOutput() = _SaveQuizSessionOutput;
}
