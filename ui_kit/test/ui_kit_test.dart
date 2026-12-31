import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  Future<void> pumpScaffold(
    WidgetTester tester,
    PreferredSizeWidget Function() buildAppBar,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await S.load(const Locale('vi'));
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, __) => MaterialApp(
          home: Builder(
            builder: (context) {
              AppDimen.of(context);
              AppColors.of(context);

              return CommonScaffold(
                appBar: buildAppBar(),
                body: const AppPageBody(child: SizedBox.shrink()),
              );
            },
          ),
        ),
      ),
    );
  }

  testWidgets('keeps the margin around the child', (tester) async {
    await tester.pumpWidget(
      const Align(
        alignment: Alignment.topLeft,
        child: AppMargin(left: 4, bottom: 12, child: SizedBox(width: 10, height: 10)),
      ),
    );

    expect(tester.getSize(find.byType(AppMargin)), const Size(14, 22));
    expect(tester.getTopLeft(find.byType(SizedBox)), const Offset(4, 0));
  });

  testWidgets('builds the default app bar from a title', (tester) async {
    await pumpScaffold(tester, () => CommonAppBar(title: 'Title'));

    expect(tester.getCenter(find.text('Title')).dx, 195);
    expect(tester.getSize(find.byType(AppBar)).height, 64);
    expect(find.byType(AppBackButton), findsOneWidget);
  });

  testWidgets('hides the leading icon and runs a custom leading action', (tester) async {
    await pumpScaffold(
      tester,
      () => CommonAppBar(title: 'Title', leadingIcon: LeadingIcon.none),
    );
    expect(find.byType(AppBackButton), findsNothing);

    var pressedCount = 0;
    await pumpScaffold(
      tester,
      () => CommonAppBar(title: 'Title', onLeadingPressed: () => pressedCount++),
    );
    await tester.tap(find.byType(AppBackButton));
    expect(pressedCount, 1);
  });

  testWidgets('uses light system bars with dark icons', (tester) async {
    await pumpScaffold(tester, () => CommonAppBar(title: 'Title'));

    final style = SystemChrome.latestStyle;
    expect(style?.statusBarColor, AppColors.current.background);
    expect(style?.statusBarIconBrightness, Brightness.dark);
    expect(style?.systemNavigationBarColor, AppColors.current.background);
    expect(style?.systemNavigationBarIconBrightness, Brightness.dark);
  });
}
