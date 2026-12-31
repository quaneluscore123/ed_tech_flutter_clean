// ignore_for_file: avoid_hard_coded_colors
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ui_kit.dart';

class AppColors {
  const AppColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.primaryGradient,
    this.background = const Color(0xFFF5F6FC),
    this.surface = const Color(0xFFFFFFFF),
    this.primary = const Color(0xFF5144CE),
    this.primaryDark = const Color(0xFF4034AD),
    this.primarySoft = const Color(0xFFEFEDFF),
    this.primarySoftShadow = const Color(0xFFD3CEF8),
    this.text = const Color(0xFF172443),
    this.textMuted = const Color(0xFF5E6A85),
    this.border = const Color(0xFFE5E8F2),
    this.track = const Color(0xFFDFE4F0),
    this.disabled = const Color(0xFFE2E5EF),
    this.disabledSoft = const Color(0xFFE8EAF2),
    this.disabledShadow = const Color(0xFFCDD2E0),
    this.disabledText = const Color(0xFF868D9F),
    this.outline = const Color(0xFFC4C9D8),
    this.success = const Color(0xFF09765D),
    this.successSoft = const Color(0xFFDEF7EE),
    this.danger = const Color(0xFFBF3447),
    this.dangerSoft = const Color(0xFFFFE9EC),
    this.warning = const Color(0xFF965211),
    this.warningSoft = const Color(0xFFFFF0CD),
    this.highlight = const Color(0xFFFFBE49),
    this.onPrimaryMuted = const Color(0xFFDCD9FF),
    this.primaryDeep = const Color(0xFF292660),
    this.accent = const Color(0xFF85E5C4),
    this.accentTrack = const Color(0xFF524D87),
    this.barrier = const Color(0x80172443),
  });

  static late AppColors current;

  SystemUiOverlayStyle get systemUiOverlayStyle => SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: background,
        systemNavigationBarColor: background,
        systemNavigationBarIconBrightness: Brightness.dark,
      );

  final Color primaryColor;
  final Color secondaryColor;
  final Color primaryTextColor;
  final Color secondaryTextColor;
  final Color background;
  final Color surface;
  final Color primary;
  final Color primaryDark;
  final Color primarySoft;
  final Color primarySoftShadow;
  final Color text;
  final Color textMuted;
  final Color border;
  final Color track;
  final Color disabled;
  final Color disabledSoft;
  final Color disabledShadow;
  final Color disabledText;
  final Color outline;
  final Color success;
  final Color successSoft;
  final Color danger;
  final Color dangerSoft;
  final Color warning;
  final Color warningSoft;
  final Color highlight;
  final Color onPrimaryMuted;
  final Color primaryDeep;
  final Color accent;
  final Color accentTrack;
  final Color barrier;

  /// gradient
  final LinearGradient primaryGradient;

  static const defaultAppColor = AppColors(
    primaryColor: Color.fromARGB(255, 166, 168, 254),
    secondaryColor: Color.fromARGB(255, 62, 62, 70),
    primaryTextColor: Color.fromARGB(255, 62, 62, 70),
    secondaryTextColor: Color.fromARGB(255, 166, 168, 254),
    primaryGradient: LinearGradient(colors: [Color(0xFFFFFFFF), Color(0xFFFE6C30)]),
  );

  static const darkThemeColor = AppColors(
    primaryColor: Color.fromARGB(255, 62, 62, 70),
    secondaryColor: Color.fromARGB(255, 166, 168, 254),
    primaryTextColor: Color.fromARGB(255, 166, 168, 254),
    secondaryTextColor: Color.fromARGB(255, 62, 62, 70),
    primaryGradient: LinearGradient(colors: [Color(0xFFFFFFFF), Color(0xFFFE6C30)]),
  );

  static AppColors of(BuildContext context) {
    final appColor = Theme.of(context).appColor;

    current = appColor;

    return current;
  }

  AppColors copyWith({
    Color? primaryColor,
    Color? secondaryColor,
    Color? primaryTextColor,
    Color? secondaryTextColor,
    LinearGradient? primaryGradient,
    Color? background,
    Color? surface,
    Color? primary,
    Color? primaryDark,
    Color? primarySoft,
    Color? primarySoftShadow,
    Color? text,
    Color? textMuted,
    Color? border,
    Color? track,
    Color? disabled,
    Color? disabledSoft,
    Color? disabledShadow,
    Color? disabledText,
    Color? outline,
    Color? success,
    Color? successSoft,
    Color? danger,
    Color? dangerSoft,
    Color? warning,
    Color? warningSoft,
    Color? highlight,
    Color? onPrimaryMuted,
    Color? primaryDeep,
    Color? accent,
    Color? accentTrack,
    Color? barrier,
  }) {
    return AppColors(
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      primaryTextColor: primaryTextColor ?? this.primaryTextColor,
      secondaryTextColor: secondaryTextColor ?? this.secondaryTextColor,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primarySoft: primarySoft ?? this.primarySoft,
      primarySoftShadow: primarySoftShadow ?? this.primarySoftShadow,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      track: track ?? this.track,
      disabled: disabled ?? this.disabled,
      disabledSoft: disabledSoft ?? this.disabledSoft,
      disabledShadow: disabledShadow ?? this.disabledShadow,
      disabledText: disabledText ?? this.disabledText,
      outline: outline ?? this.outline,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      highlight: highlight ?? this.highlight,
      onPrimaryMuted: onPrimaryMuted ?? this.onPrimaryMuted,
      primaryDeep: primaryDeep ?? this.primaryDeep,
      accent: accent ?? this.accent,
      accentTrack: accentTrack ?? this.accentTrack,
      barrier: barrier ?? this.barrier,
    );
  }
}
