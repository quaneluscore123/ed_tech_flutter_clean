import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';
import 'package:ui_kit/ui_kit.dart';

class QuizProgressChart extends StatelessWidget {
  const QuizProgressChart({required this.attempts, super.key});

  final List<QuizAttempt> attempts;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.current;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppMargin(
            bottom: Dimens.d5.responsive(),
            child: Text(
              S.current.progressByAttempt,
              style: AppTextStyles.base(
                size: Dimens.d17.responsive(),
                weight: FontWeight.w700,
              ),
            ),
          ),
          CustomPaint(
            size: Size(double.infinity, Dimens.d181.responsive()),
            painter: _QuizProgressChartPainter(
              scores: attempts
                  .map((attempt) => attempt.correctCount * QuizConstants.maxScore / attempt.total)
                  .toList(growable: false),
              scoreLabels: attempts.map((attempt) => '${attempt.correctCount}').toList(),
              labels: attempts.map((attempt) => S.current.attemptNumber(attempt.number)).toList(),
              lineColor: colors.primary,
              gridColor: colors.border,
              pointColor: colors.surface,
              axisStyle: AppTextStyles.base(
                size: Dimens.d13.responsive(),
                color: colors.textMuted,
              ),
              scoreStyle: AppTextStyles.base(
                size: Dimens.d14.responsive(),
                weight: FontWeight.w700,
                color: colors.primary,
              ),
              unit: Dimens.d1.responsive(),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizProgressChartPainter extends CustomPainter {
  const _QuizProgressChartPainter({
    required this.scores,
    required this.scoreLabels,
    required this.labels,
    required this.lineColor,
    required this.gridColor,
    required this.pointColor,
    required this.axisStyle,
    required this.scoreStyle,
    required this.unit,
  });

  static const _axisValues = [0, 5, QuizConstants.maxScore];
  static const _top = 21.0;
  static const _bottom = 145.0;
  static const _axisWidth = 27.0;
  static const _pointInset = 19.0;
  static const _labelCenter = 168.0;
  static const _scoreOffset = 21.0;

  final List<double> scores;
  final List<String> scoreLabels;
  final List<String> labels;
  final Color lineColor;
  final Color gridColor;
  final Color pointColor;
  final TextStyle axisStyle;
  final TextStyle scoreStyle;
  final double unit;

  double _y(num score) => (_bottom - (_bottom - _top) * score / QuizConstants.maxScore) * unit;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1.5;
    for (final value in _axisValues) {
      final y = _y(value);
      canvas.drawLine(Offset(_axisWidth * unit, y), Offset(size.width, y), gridPaint);
      _drawText(canvas, '$value', axisStyle, (text) => Offset(0, y - text.height / 2));
    }

    final start = (_axisWidth + _pointInset) * unit;
    final width = size.width - start - (_pointInset + 4) * unit;
    final points = [
      for (var i = 0; i < scores.length; i++)
        Offset(
          start + width * (scores.length == 1 ? 0.5 : i / (scores.length - 1)),
          _y(scores[i]),
        ),
    ];
    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5 * unit
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(Path()..addPolygon(points, false), linePaint);

    for (var i = 0; i < points.length; i++) {
      final point = points[i];
      canvas
        ..drawCircle(point, 5 * unit, Paint()..color = pointColor)
        ..drawCircle(point, 5 * unit, linePaint..strokeWidth = 3 * unit);
      _drawText(
        canvas,
        scoreLabels[i],
        scoreStyle,
        (text) => point - Offset(text.width / 2, _scoreOffset * unit + text.height / 2),
      );
      _drawText(
        canvas,
        labels[i],
        axisStyle,
        (text) => Offset(point.dx - text.width / 2, _labelCenter * unit - text.height / 2),
      );
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    TextStyle style,
    Offset Function(TextPainter textPainter) offsetOf,
  ) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter
      ..paint(canvas, offsetOf(textPainter))
      ..dispose();
  }

  @override
  bool shouldRepaint(_QuizProgressChartPainter oldDelegate) => true;
}
