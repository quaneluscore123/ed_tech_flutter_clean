import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../data.dart';

part 'api_quiz_response_data.freezed.dart';
part 'api_quiz_response_data.g.dart';

@freezed
sealed class ApiQuizResponseData with _$ApiQuizResponseData {
  const ApiQuizResponseData._();
  const factory ApiQuizResponseData({
    @JsonKey(name: 'response_code') int? responseCode,
    @JsonKey(name: 'results') List<ApiQuizQuestionData>? results,
  }) = _ApiQuizResponseData;

  factory ApiQuizResponseData.fromJson(Map<String, dynamic> json) =>
      _$ApiQuizResponseDataFromJson(json);
}
