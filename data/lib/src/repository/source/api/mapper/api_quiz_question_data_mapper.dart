import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';

@Injectable()
class ApiQuizQuestionDataMapper extends BaseDataMapper<ApiQuizQuestionData, QuizQuestion> {
  @override
  QuizQuestion mapToEntity(ApiQuizQuestionData? data) {
    final correctAnswer = Uri.decodeComponent(data?.correctAnswer ?? '');
    final options = [
      correctAnswer,
      ...?data?.incorrectAnswers?.map(Uri.decodeComponent),
    ]..shuffle();

    return QuizQuestion(
      content: Uri.decodeComponent(data?.question ?? ''),
      options: options,
      correctIndex: options.indexOf(correctAnswer),
    );
  }
}
