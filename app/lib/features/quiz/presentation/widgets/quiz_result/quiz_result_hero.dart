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
        color: colors.studyResultHero,
        borderRadius: BorderRadius.circular(Dimens.d20.responsive()),
      ),
      child: Row(
        children: [
          CustomPaint(
            painter: _ScoreRingPainter(
              progress: attempt.correctCount / attempt.total,
              color: colors.studyRing,
              trackColor: colors.studyRingTrack,
              strokeWidth: Dimens.d11.responsive(),
            ),
            child: SizedBox(
              width: Dimens.d128.responsive(),
              height: Dimens.d128.responsive(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppSpacing.vertical(Dimens.d10.responsive()),
                  Text(
                    '${attempt.correctCount}/${attempt.total}',
                    style: AppTextStyles.study(
                      size: Dimens.d30.responsive(),
                      weight: FontWeight.w700,
                      color: colors.studySurface,
                      height: 1.2,
                    ),
                  ),
                  AppSpacing.vertical(Dimens.d2.responsive()),
                  Text(
                    S.current.points,
                    style: AppTextStyles.study(
                      size: Dimens.d13.responsive(),
                      color: colors.studyHeroLabel,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AppSpacing.horizontal(Dimens.d24.responsive()),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: Dimens.d30.responsive()),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppPill(
                    text: attempt.isPassed ? S.current.passed : S.current.notPassed,
                    minWidth: Dimens.d74.responsive(),
                    backgroundColor:
                        attempt.isPassed ? colors.studySuccessSoft : colors.studyDangerSoft,
                    textColor: attempt.isPassed ? colors.studySuccess : colors.studyDanger,
                  ),
                  AppSpacing.vertical(Dimens.d11.responsive()),
                  Text(
                    S.current.subjectInformatics,
                    style: AppTextStyles.study(
                      size: Dimens.d21.responsive(),
                      weight: FontWeight.w700,
                      color: colors.studySurface,
                    ),
                  ),
                  AppSpacing.vertical(Dimens.d6.responsive()),
                  Text(
                    S.current.attemptTitle(
                      attempt.number,
                      QuizFormat.clock(attempt.durationInSeconds),
                    ),
                    style: AppTextStyles.study(
                      size: Dimens.d15.responsive(),
                      color: colors.studyHeroLabel,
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
