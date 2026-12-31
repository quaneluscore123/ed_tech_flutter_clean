import 'package:flutter/gestures.dart';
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

  group('AppButton', () {
    Future<TestGesture> pumpButton(
      WidgetTester tester, {
      VoidCallback? onPressed,
      bool disableAnimations = false,
    }) async {
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (_, __) => MaterialApp(
            home: Builder(
              builder: (context) {
                AppDimen.of(context);
                AppColors.of(context);

                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(disableAnimations: disableAnimations),
                  child: Center(child: AppButton(text: 'Start', onPressed: onPressed)),
                );
              },
            ),
          ),
        ),
      );
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);

      return mouse;
    }

    double angleOf(WidgetTester tester) {
      final transform = tester.widget<Transform>(
        find.descendant(of: find.byType(AnimatedBuilder), matching: find.byType(Transform)).first,
      );

      return transform.transform.entry(1, 0);
    }

    Future<List<double>> hoverAngles(WidgetTester tester, TestGesture mouse) async {
      await mouse.moveTo(tester.getCenter(find.byType(AppButton)));
      final angles = <double>[];
      for (var i = 0; i < 70; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        angles.add(angleOf(tester));
      }

      return angles;
    }

    testWidgets('sways smoothly to both sides on hover and settles', (tester) async {
      final mouse = await pumpButton(tester, onPressed: () {});
      final angles = await hoverAngles(tester, mouse);

      expect(angles.any((angle) => angle > 0.01), isTrue);
      expect(angles.any((angle) => angle < -0.01), isTrue);
      for (var i = 1; i < angles.length; i++) {
        expect((angles[i] - angles[i - 1]).abs(), lessThan(0.008));
      }
      expect(angles.last, closeTo(0, 1e-9));
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('stays still when disabled', (tester) async {
      final mouse = await pumpButton(tester);
      expect(await hoverAngles(tester, mouse), everyElement(0));
    });

    testWidgets('stays still when animations are off', (tester) async {
      final mouse = await pumpButton(tester, onPressed: () {}, disableAnimations: true);
      expect(await hoverAngles(tester, mouse), everyElement(0));
    });

    testWidgets('sinks while pressed and still handles the tap', (tester) async {
      var pressedCount = 0;
      await pumpButton(tester, onPressed: () => pressedCount++);
      final top = tester.getTopLeft(find.byType(TextButton)).dy;

      final touch = await tester.startGesture(tester.getCenter(find.byType(AppButton)));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.byType(TextButton)).dy, greaterThan(top));

      await touch.up();
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.byType(TextButton)).dy, top);
      expect(pressedCount, 1);
    });
  });
}
