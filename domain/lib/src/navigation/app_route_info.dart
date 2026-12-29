import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain.dart';

part 'app_route_info.freezed.dart';

/// page
@freezed
class AppRouteInfo with _$AppRouteInfo {
  const factory AppRouteInfo.login() = _Login;
  const factory AppRouteInfo.main() = _Main;
  const factory AppRouteInfo.itemDetail(User user) = _UserDetail;
  const factory AppRouteInfo.studyHome() = _StudyHome;
  const factory AppRouteInfo.quiz(QuizSession session) = _Quiz;
  const factory AppRouteInfo.quizResult(
    QuizAttempt attempt, {
    @Default(false) bool isTimeUp,
  }) = _QuizResult;
  const factory AppRouteInfo.quizReview(QuizAttempt attempt, {int? initialIndex}) = _QuizReview;
  const factory AppRouteInfo.quizPractice(QuizAttempt attempt) = _QuizPractice;
  const factory AppRouteInfo.quizHistory() = _QuizHistory;
}
