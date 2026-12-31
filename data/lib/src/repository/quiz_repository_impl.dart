import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared/shared.dart';

import '../../data.dart';

@LazySingleton(as: QuizRepository)
class QuizRepositoryImpl implements QuizRepository {
  QuizRepositoryImpl(
    this._quizApiService,
    this._quizPreferences,
    this._apiQuizQuestionDataMapper,
    this._preferenceQuizDataMapper,
  );

  final QuizApiService _quizApiService;
  final QuizPreferences _quizPreferences;
  final ApiQuizQuestionDataMapper _apiQuizQuestionDataMapper;
  final PreferenceQuizDataMapper _preferenceQuizDataMapper;

  late final _overviewSubject = BehaviorSubject.seeded(_readOverview());

  @override
  QuizOverview get overview => _overviewSubject.value;

  @override
  Stream<QuizOverview> get overviewStream => _overviewSubject.stream;

  @override
  Future<List<QuizQuestion>> getQuestions() async {
    final response = await _quizApiService.getQuestions();
    if (response?.responseCode == QuizConstants.rateLimitResponseCode) {
      throw const RemoteException(
        kind: RemoteExceptionKind.serverDefined,
        httpErrorCode: QuizConstants.rateLimitHttpCode,
      );
    }

    if (response?.responseCode != QuizConstants.successResponseCode) {
      throw const RemoteException(kind: RemoteExceptionKind.serverDefined);
    }

    final questions = _apiQuizQuestionDataMapper.mapToListEntity(response?.results);
    if (questions.length != QuizConstants.questionCount || !questions.every(_isValid)) {
      throw const RemoteException(kind: RemoteExceptionKind.decodeError);
    }

    return [
      for (var i = 0; i < questions.length; i++) questions[i].copyWith(id: '${i + 1}'),
    ];
  }

  @override
  Future<void> startSession(QuizSession session) async {
    await _storeSession(session);
    _overviewSubject.add(overview.copyWith(session: session));
  }

  @override
  Future<void> saveSession(QuizSession session) async {
    if (overview.session?.id != session.id) {
      return;
    }

    _overviewSubject.add(overview.copyWith(session: session));
    await _storeSession(session);
  }

  @override
  Future<void> finishSession(QuizAttempt attempt) async {
    if (overview.attempts.any((element) => element.sessionId == attempt.sessionId)) {
      return;
    }

    final attempts = [attempt, ...overview.attempts];
    final isSaved = await _quizPreferences.saveAttempts(
      attempts.map(_preferenceQuizDataMapper.mapToAttemptData).toList(),
    );
    if (!isSaved) {
      throw const AppUncaughtException('Cannot save quiz attempt');
    }

    _overviewSubject.add(QuizOverview(attempts: attempts));
    await _quizPreferences.clearSession();
  }

  Future<void> _storeSession(QuizSession session) async {
    final isSaved =
        await _quizPreferences.saveSession(_preferenceQuizDataMapper.mapToSessionData(session));
    if (!isSaved) {
      throw const AppUncaughtException('Cannot save quiz session');
    }
  }

  QuizOverview _readOverview() {
    final session = _quizPreferences.session;
    final attempts = _quizPreferences.attempts.map(_preferenceQuizDataMapper.mapToAttempt).toList();
    final isSubmitted = attempts.any((attempt) => attempt.sessionId == session?.id);

    return QuizOverview(
      session:
          session == null || isSubmitted ? null : _preferenceQuizDataMapper.mapToSession(session),
      attempts: attempts,
    );
  }

  bool _isValid(QuizQuestion question) {
    return question.content.trim().isNotEmpty &&
        question.options.every((option) => option.trim().isNotEmpty) &&
        question.options.toSet().length == QuizConstants.optionCount &&
        question.options.length == QuizConstants.optionCount;
  }
}
