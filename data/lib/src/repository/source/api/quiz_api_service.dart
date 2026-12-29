import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../data.dart';

@LazySingleton()
class QuizApiService {
  QuizApiService(this._openTriviaApiClient);

  final OpenTriviaApiClient _openTriviaApiClient;

  Future<ApiQuizResponseData?> getQuestions() {
    return _openTriviaApiClient.request(
      method: RestMethod.get,
      path: 'api.php',
      queryParameters: {
        'amount': QuizConstants.questionCount,
        'category': QuizConstants.categoryId,
        'type': 'multiple',
        'encode': 'url3986',
      },
      successResponseMapperType: SuccessResponseMapperType.jsonObject,
      decoder: jsonObjectDecoder(ApiQuizResponseData.fromJson),
    );
  }
}
