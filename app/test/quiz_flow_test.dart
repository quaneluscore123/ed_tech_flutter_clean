import 'package:app/app.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

import 'quiz_test_app.dart';

void main() {
  final now = DateTime.now();
  const answers = <int?>[2, 2, 2, 1, 2, 2, 2, 0, 2, null];

  testWidgets('starts a quiz, answers, flags and submits once', (tester) async {
    final repository = await pumpQuizApp(tester);
    await tapText(tester, 'Bắt đầu làm bài');
    expect(find.text('Câu 1 / 10'), findsOneWidget);

    await tapText(tester, 'DNS');
    await tapText(tester, 'Đánh dấu');
    expect(find.text('Đã trả lời 1/10'), findsOneWidget);
    expect(repository.overview.session?.answers.first, 2);
    expect(repository.overview.session?.flaggedIndexes, [0]);

    await tapText(tester, 'Bỏ chọn đáp án');
    expect(repository.overview.session?.answeredCount, 0);
    expect(repository.overview.session?.flaggedIndexes, [0]);

    await tapText(tester, 'HTTP');
    await tapText(tester, 'Danh sách câu');
    await tapText(tester, '9');
    expect(find.text('Câu 9 / 10'), findsOneWidget);

    await tapText(tester, 'Nộp bài');
    await tapText(tester, 'Quay lại câu 2');
    expect(find.text('Câu 2 / 10'), findsOneWidget);

    await tapText(tester, 'Nộp bài');
    await tapText(tester, 'Xác nhận nộp bài');
    expect(find.text('Kết quả luyện thi'), findsOneWidget);
    expect(find.text('0/10'), findsOneWidget);
    expect(repository.overview.attempts, hasLength(1));
    expect(repository.overview.session, isNull);

    await tester.tap(find.byType(AppBackButton).last);
    await settle(tester);
    expect(find.text('Bắt đầu làm bài'), findsOneWidget);
    expect(find.text('Lần 1 · Tin học'), findsOneWidget);
    await disposeQuizApp(tester);
  });

  testWidgets('resumes a session at the saved question', (tester) async {
    await pumpQuizApp(
      tester,
      overview: QuizOverview(
        session: quizSession(remaining: const Duration(minutes: 5), answers: answers),
      ),
    );
    expect(find.text('Bạn đang ở câu 4'), findsOneWidget);
    expect(find.text('Đã trả lời 9/10 câu'), findsOneWidget);
    await tapText(tester, 'Tiếp tục làm bài');
    expect(find.text('Câu 4 / 10'), findsOneWidget);
    await disposeQuizApp(tester);
  });

  testWidgets('closes the open sheet and submits when time runs out', (tester) async {
    final repository = await pumpQuizApp(
      tester,
      overview: QuizOverview(
        session: quizSession(remaining: const Duration(seconds: 5), answers: answers),
      ),
    );
    await tapText(tester, 'Tiếp tục làm bài');
    expect(find.text('Còn dưới 1 phút. Bài sẽ tự nộp khi hết giờ.'), findsOneWidget);
    await tapText(tester, 'Danh sách câu');
    expect(find.text('Danh sách câu hỏi'), findsOneWidget);

    await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 5)));
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);
    await settle(tester);
    expect(find.text('Danh sách câu hỏi'), findsNothing);
    expect(find.text('Đã hết giờ làm bài'), findsOneWidget);
    expect(repository.overview.attempts, hasLength(1));

    await tapText(tester, 'Xem kết quả');
    expect(find.text('Đã hết giờ làm bài'), findsNothing);
    expect(find.text('Lần 4 · 10:00'), findsOneWidget);
    await disposeQuizApp(tester);
  });

  testWidgets('returns home when the session no longer exists', (tester) async {
    final repository = await pumpQuizApp(
      tester,
      overview: QuizOverview(
        session: quizSession(remaining: const Duration(minutes: 5), answers: answers),
      ),
    );
    await tapText(tester, 'Tiếp tục làm bài');
    await repository.finishSession(quizAttempt(number: 4, answers: answers, submittedAt: now));
    await tapText(tester, 'Nộp bài');
    await tapText(tester, 'Xác nhận nộp bài');
    expect(find.text('Bắt đầu làm bài').hitTestable(), findsOneWidget);
    expect(repository.overview.attempts, hasLength(1));
    await disposeQuizApp(tester);
  });

  testWidgets('submits a session that expired while the app was closed', (tester) async {
    final repository = await pumpQuizApp(
      tester,
      overview: QuizOverview(
        session: quizSession(remaining: const Duration(minutes: -3), answers: answers),
      ),
    );
    await settle(tester);
    expect(find.text('Đã hết giờ làm bài'), findsOneWidget);
    expect(repository.overview.attempts, hasLength(1));
    expect(repository.overview.attempts.first.durationInSeconds, 600);
    await disposeQuizApp(tester);
  });

  testWidgets('locks the button for five seconds after a rate limit', (tester) async {
    final repository = await pumpQuizApp(tester);
    repository.loadException = const RemoteException(
      kind: RemoteExceptionKind.serverDefined,
      httpErrorCode: QuizConstants.rateLimitHttpCode,
    );
    await tapText(tester, 'Bắt đầu làm bài');
    expect(find.text('Chưa tải được đề'), findsOneWidget);
    await tapText(tester, 'Thử lại sau 5 giây');
    expect(repository.loadCount, 1);
    expect(repository.overview.session, isNull);

    await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 5)));
    await tester.pump(const Duration(seconds: 1));
    repository.loadException = null;
    await tapText(tester, 'Thử lại');
    expect(find.text('Câu 1 / 10'), findsOneWidget);
    expect(repository.loadCount, 2);
    await disposeQuizApp(tester);
  });

  testWidgets('reviews by filter and practices incorrect questions', (tester) async {
    final attempt = quizAttempt(number: 4, answers: answers, submittedAt: now);
    final repository = await pumpQuizApp(tester, overview: QuizOverview(attempts: [attempt]));
    await tapText(tester, 'Lần 4 · Tin học');
    expect(find.text('7/10'), findsOneWidget);

    await tapText(tester, 'Xem lại bài');
    expect(find.text('Câu 4 / 10'), findsOneWidget);
    await tapText(tester, 'Câu sai tiếp');
    expect(find.text('Câu 8 / 10'), findsOneWidget);
    await tapText(tester, 'Bỏ trống 1');
    expect(find.text('Câu 10 / 10'), findsOneWidget);
    await tester.tap(find.byType(AppBackButton).last);
    await settle(tester);

    await tapText(tester, 'Luyện lại 3 câu chưa đúng');
    await tapText(tester, 'DNS');
    expect(find.text('Chính xác!'), findsOneWidget);
    await tapText(tester, 'Câu tiếp');
    await tapText(tester, 'FTP');
    expect(find.text('Chưa đúng · Đáp án đúng C'), findsOneWidget);
    await tapText(tester, 'DNS');
    await tapText(tester, 'Câu tiếp');
    await tapText(tester, 'DNS');
    await tapText(tester, 'Hoàn thành');
    expect(find.text('2/3'), findsOneWidget);
    expect(repository.overview.attempts, [attempt]);
    await disposeQuizApp(tester);
  });

  testWidgets('handles a perfect attempt, empty filters and single point chart', (tester) async {
    final attempt = quizAttempt(
      number: 1,
      answers: List.filled(QuizConstants.questionCount, 2),
      submittedAt: now,
    );
    await pumpQuizApp(tester, overview: QuizOverview(attempts: [attempt]));
    await tapText(tester, 'Lịch sử');
    expect(find.byType(QuizProgressChart), findsOneWidget);
    await tapText(tester, 'Lần 1 · Tin học');
    expect(find.textContaining('Luyện lại'), findsNothing);
    await tapText(tester, 'Xem lại bài');
    await tapText(tester, 'Sai 0');
    expect(find.text('Không có câu nào trong mục này.'), findsOneWidget);
    await disposeQuizApp(tester);
  });

  testWidgets('shows an empty history', (tester) async {
    await pumpQuizApp(tester);
    await tapText(tester, 'Lịch sử');
    expect(find.text('Bạn chưa nộp bài nào.'), findsOneWidget);
    await disposeQuizApp(tester);
  });

  testWidgets('scrolls long content on a small screen', (tester) async {
    final question = quizQuestion.copyWith(
      content: List.filled(12, quizQuestion.content).join(' '),
      options: List.generate(4, (index) => '$index ${quizQuestion.content * 3}'),
    );
    final session = quizSession(remaining: const Duration(seconds: 50), answers: answers);
    await pumpQuizApp(
      tester,
      overview: QuizOverview(
        session: session.copyWith(questions: List.filled(10, question)),
      ),
    );
    tester.view.physicalSize = const Size(320, 568);
    await settle(tester);
    await tapText(tester, 'Tiếp tục làm bài');
    await tester.drag(find.byType(SingleChildScrollView).last, const Offset(0, -300));
    await settle(tester);
    expect(find.text('Câu tiếp').hitTestable(), findsOneWidget);
    await tapText(tester, 'Nộp bài');
    expect(find.text('Xác nhận nộp bài').hitTestable(), findsOneWidget);
    await disposeQuizApp(tester);
  });
}
