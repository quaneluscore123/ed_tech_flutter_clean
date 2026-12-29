typedef Decoder<T extends Object> = T Function(Object? data);

typedef JsonObjectDecoder<T extends Object> = T Function(Map<String, dynamic> json);

Decoder<T> jsonObjectDecoder<T extends Object>(JsonObjectDecoder<T> fromJson) =>
    (data) => fromJson(data as Map<String, dynamic>);
