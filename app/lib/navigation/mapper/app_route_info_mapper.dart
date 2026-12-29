import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../app.dart';

@LazySingleton(as: BaseRouteInfoMapper)
class AppRouteInfoMapper extends BaseRouteInfoMapper {
  @override
  PageRouteInfo map(AppRouteInfo appRouteInfo) {
    return appRouteInfo.when(
      login: () => const LoginRoute(),
      main: () => const MainRoute(),
      itemDetail: (user) => ItemDetailRoute(user: user),
      studyHome: () => const StudyHomeRoute(),
      quiz: (session) => QuizRoute(session: session),
      quizResult: (attempt, isTimeUp) => QuizResultRoute(attempt: attempt, isTimeUp: isTimeUp),
      quizReview: (attempt, initialIndex) =>
          QuizReviewRoute(attempt: attempt, initialIndex: initialIndex),
      quizPractice: (attempt) => QuizPracticeRoute(attempt: attempt),
      quizHistory: () => const QuizHistoryRoute(),
    );
  }
}
