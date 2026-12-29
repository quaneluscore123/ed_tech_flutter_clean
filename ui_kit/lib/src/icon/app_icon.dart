import 'package:flutter/material.dart';

enum AppIconType { back, check, close, chevron, clock }

class AppIcon extends StatelessWidget {
  const AppIcon({
    required this.type,
    required this.size,
    required this.color,
    this.strokeWidth = 2,
    super.key,
  });

  final AppIconType type;
  final double size;
  final Color color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _AppIconPainter(type: type, color: color, strokeWidth: strokeWidth),
    );
  }
}

class _AppIconPainter extends CustomPainter {
  const _AppIconPainter({
    required this.type,
    required this.color,
    required this.strokeWidth,
  });

  static const _viewBox = 24.0;

  final AppIconType type;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / _viewBox;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth / scale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..scale(scale)
      ..drawPath(_path, paint);
  }

  Path get _path {
    final path = Path();
    switch (type) {
      case AppIconType.back:
        path
          ..moveTo(22, 12)
          ..lineTo(2, 12)
          ..moveTo(11, 3)
          ..lineTo(2, 12)
          ..lineTo(11, 21);
        break;
      case AppIconType.check:
        path
          ..moveTo(3, 13)
          ..lineTo(9, 19)
          ..lineTo(21, 5);
        break;
      case AppIconType.close:
        path
          ..moveTo(4, 4)
          ..lineTo(20, 20)
          ..moveTo(20, 4)
          ..lineTo(4, 20);
        break;
      case AppIconType.chevron:
        path
          ..moveTo(8, 3)
          ..lineTo(17, 12)
          ..lineTo(8, 21);
        break;
      case AppIconType.clock:
        path
          ..addOval(const Rect.fromLTWH(1.5, 1.5, 21, 21))
          ..moveTo(12, 6)
          ..lineTo(12, 12.5)
          ..lineTo(16, 15);
        break;
    }

    return path;
  }

  @override
  bool shouldRepaint(_AppIconPainter oldDelegate) =>
      oldDelegate.type != type ||
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth;
}
