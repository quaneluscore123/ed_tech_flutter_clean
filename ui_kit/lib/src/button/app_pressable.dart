import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../ui_kit.dart';

class AppPressable extends StatefulWidget {
  const AppPressable({
    required this.child,
    required this.shadowColor,
    required this.borderRadius,
    this.isEnabled = true,
    super.key,
  });

  final Widget child;
  final Color shadowColor;
  final double borderRadius;
  final bool isEnabled;

  @override
  State<AppPressable> createState() => _AppPressableState();
}

class _AppPressableState extends State<AppPressable> with SingleTickerProviderStateMixin {
  static const _pressDuration = Duration(milliseconds: 100);
  static const _swayDuration = Duration(milliseconds: 900);
  static const _swayCount = 3;
  static const _maxSwayAngle = 0.02;

  late final _swayController = AnimationController(vsync: this, duration: _swayDuration);

  Offset? _downPosition;

  double get _swayAngle {
    final progress = _swayController.value;

    return _maxSwayAngle * sin(pi * progress) * sin(2 * pi * _swayCount * progress);
  }

  void _sway() {
    if (widget.isEnabled &&
        !_swayController.isAnimating &&
        !MediaQuery.disableAnimationsOf(context)) {
      _swayController.forward(from: 0);
    }
  }

  void _release() {
    if (_downPosition != null) {
      setState(() => _downPosition = null);
    }
  }

  void _onPointerMove(PointerMoveEvent event) {
    final downPosition = _downPosition;
    if (downPosition != null && (event.position - downPosition).distance > kTouchSlop) {
      _release();
    }
  }

  @override
  void dispose() {
    _swayController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shadowHeight = Dimens.d4.responsive();
    final isPressed = widget.isEnabled && _downPosition != null;

    return MouseRegion(
      onEnter: (_) => _sway(),
      child: Listener(
        onPointerDown: (event) => setState(() => _downPosition = event.position),
        onPointerMove: _onPointerMove,
        onPointerUp: (_) => _release(),
        onPointerCancel: (_) => _release(),
        child: AnimatedBuilder(
          animation: _swayController,
          builder: (_, child) => Transform.rotate(
              angle: _swayAngle,
              filterQuality: _swayController.isAnimating ? FilterQuality.medium : null,
              child: child),
          child: RepaintBoundary(
            child: AnimatedContainer(
              duration: _pressDuration,
              curve: Curves.easeOut,
              transform: Matrix4.translationValues(0, isPressed ? shadowHeight : 0, 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                boxShadow: [
                  BoxShadow(
                    color: widget.shadowColor,
                    offset: Offset(0, isPressed ? 0 : shadowHeight),
                  ),
                ],
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
