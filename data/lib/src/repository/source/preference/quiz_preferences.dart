import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../data.dart';

@LazySingleton()
class QuizPreferences {
  QuizPreferences(this._sharedPreference);

  final SharedPreferences _sharedPreference;

  PreferenceQuizSessionData? get session {
    final session = _sharedPreference.getString(SharedPreferenceKeys.quizSession);
    if (session == null) {
      return null;
    }

    return PreferenceQuizSessionData.fromJson(json.decode(session) as Map<String, dynamic>);
  }

  List<PreferenceQuizAttemptData> get attempts {
    final attempts = _sharedPreference.getStringList(SharedPreferenceKeys.quizAttempts) ?? [];

    return attempts
        .map((attempt) => PreferenceQuizAttemptData.fromJson(
              json.decode(attempt) as Map<String, dynamic>,
            ))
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
}
