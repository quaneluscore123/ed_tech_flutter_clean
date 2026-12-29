import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../data.dart';

@LazySingleton()
class QuizPreferences with LogMixin {
  QuizPreferences(this._sharedPreference);

  final SharedPreferences _sharedPreference;

  PreferenceQuizSessionData? get session {
    final session = _sharedPreference.getString(SharedPreferenceKeys.quizSession);
    if (session == null) {
      return null;
    }

    return _decode(session, PreferenceQuizSessionData.fromJson);
  }

  List<PreferenceQuizAttemptData> get attempts {
    final attempts = _sharedPreference.getStringList(SharedPreferenceKeys.quizAttempts) ?? [];

    return attempts
        .map((attempt) => _decode(attempt, PreferenceQuizAttemptData.fromJson))
        .nonNulls
        .toList();
  }

  Future<bool> saveSession(PreferenceQuizSessionData session) {
    return _sharedPreference.setString(SharedPreferenceKeys.quizSession, json.encode(session));
  }

  Future<bool> clearSession() {
    return _sharedPreference.remove(SharedPreferenceKeys.quizSession);
  }

  Future<bool> saveAttempts(List<PreferenceQuizAttemptData> attempts) {
    return _sharedPreference.setStringList(
      SharedPreferenceKeys.quizAttempts,
      attempts.map(json.encode).toList(),
    );
  }

  T? _decode<T extends Object>(String source, T Function(Map<String, dynamic> json) fromJson) {
    try {
      return fromJson(json.decode(source) as Map<String, dynamic>);
    } catch (e, stackTrace) {
      logE('Skip unreadable quiz data', errorObject: e, stackTrace: stackTrace);

      return null;
    }
  }
}
