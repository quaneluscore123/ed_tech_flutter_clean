import 'package:shared/shared.dart';

import '../../../../../../../data.dart';

class JsonObjectResponseMapper<T extends Object> extends BaseSuccessResponseMapper<T, T> {
  @override
  T? mapToDataModel({
    required Object? response,
    Decoder<T>? decoder,
  }) {
    return decoder != null && response is Map<String, dynamic> ? decoder(response) : null;
  }
}
