class QuizConstants {
  const QuizConstants._();

  static const categoryId = 18;
  static const questionCount = 10;
  static const optionCount = 4;
  static const quizDuration = Duration(minutes: 10);
  static const lowTimeThresholdInSeconds = 60;
  static const passScore = 7;
  static const maxScore = 10;
  static const rateLimitRetryDuration = Duration(seconds: 5);
  static const rateLimitHttpCode = 429;
  static const successResponseCode = 0;
  static const rateLimitResponseCode = 5;
  static const recentAttemptCount = 2;
  static const chartAttemptCount = 5;
}
