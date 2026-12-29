import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';

part 'watch_quiz_overview_use_case.freezed.dart';

@Injectable()
class WatchQuizOverviewUseCase extends BaseStreamUseCase<WatchQuizOverviewInput, QuizOverview> {
  const WatchQuizOverviewUseCase(this._quizRepository);

  final QuizRepository _quizRepository;

  @protected
  @override
  Stream<QuizOverview> buildUseCase(WatchQuizOverviewInput input) {
    return _quizRepository.overviewStream;
  }
}

@freezed
sealed class WatchQuizOverviewInput extends BaseInput with _$WatchQuizOverviewInput {
  const WatchQuizOverviewInput._();
  const factory WatchQuizOverviewInput() = _WatchQuizOverviewInput;
}
