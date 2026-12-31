import 'dart:math';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../../app.dart';

class QuizResultHero extends StatelessWidget {
  const QuizResultHero({required this.attempt, super.key});

  final QuizAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return Container(
      height: Dimens.d173.responsive(),
      padding: EdgeInsets.only(left: Dimens.d24.responsive(), right: Dimens.d16.responsive()),
      decoration: BoxDecoration(
        color: colors.primaryDeep,
        borderRadius: BorderRadius.circular(Dimens.d20.responsive()),
      ),
      child: Row(
        children: [
          AppMargin(
            right: Dimens.d24.responsive(),
            child: CustomPaint(
              painter: _ScoreRingPainter(
                progress: attempt.correctCount / attempt.total,
                color: colors.accent,
                trackColor: colors.accentTrack,
                strokeWidth: Dimens.d11.responsive(),
              ),
              child: SizedBox(
                width: Dimens.d128.responsive(),
                height: Dimens.d128.responsive(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppMargin(
                      top: Dimens.d10.responsive(),
                      bottom: Dimens.d2.responsive(),
                      child: Text(
                        '${attempt.correctCount}/${attempt.total}',
                        style: AppTextStyles.base(
                          size: Dimens.d30.responsive(),
                          weight: FontWeight.w700,
                          color: colors.surface,
                          height: 1.2,
                        ),
                      ),
                    ),
                    Text(
                      S.current.points,
                      style: AppTextStyles.base(
                        size: Dimens.d13.responsive(),
                        color: colors.onPrimaryMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: AppMargin(
              bottom: Dimens.d30.responsive(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppMargin(
                    bottom: Dimens.d11.responsive(),
                    child: AppPill(
                      text: attempt.isPassed ? S.current.passed : S.current.notPassed,
                      minWidth: Dimens.d74.responsive(),
                      backgroundColor: attempt.isPassed ? colors.successSoft : colors.dangerSoft,
                      textColor: attempt.isPassed ? colors.success : colors.danger,
                    ),
                  ),
                  AppMargin(
                    bottom: Dimens.d6.responsive(),
                    child: Text(
                      S.current.subjectInformatics,
                      style: AppTextStyles.base(
                        size: Dimens.d21.responsive(),
                        weight: FontWeight.w700,
                        color: colors.surface,
                      ),
                    ),
                  ),
                  Text(
                    S.current.attemptTitle(
                      attempt.number,
                      QuizFormat.clock(attempt.durationInSeconds),
                    ),
                    style: AppTextStyles.base(
                      size: Dimens.d15.responsive(),
                      color: colors.onPrimaryMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  const _ScoreRingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = trackColor;
    canvas.drawOval(rect, paint);
    if (progress > 0) {
      canvas.drawArc(rect, -pi / 2, 2 * pi * progress, false, paint..color = color);
    }
  }

  @override
  bool shouldRepaint(_ScoreRingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.strokeWidth != strokeWidth;
}
