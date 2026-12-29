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
    this.studyBackground = const Color(0xFFF5F6FC),
    this.studySurface = const Color(0xFFFFFFFF),
    this.studyPrimary = const Color(0xFF5144CE),
    this.studyPrimaryDark = const Color(0xFF4034AD),
    this.studyPrimarySoft = const Color(0xFFEFEDFF),
    this.studyInk = const Color(0xFF172443),
    this.studyMuted = const Color(0xFF5E6A85),
    this.studyBorder = const Color(0xFFE5E8F2),
    this.studyTrack = const Color(0xFFDFE4F0),
    this.studyDisabled = const Color(0xFFE2E5EF),
    this.studyDisabledSoft = const Color(0xFFE8EAF2),
    this.studyDisabledText = const Color(0xFF868D9F),
    this.studyRadio = const Color(0xFFC4C9D8),
    this.studySuccess = const Color(0xFF09765D),
    this.studySuccessSoft = const Color(0xFFDEF7EE),
    this.studyDanger = const Color(0xFFBF3447),
    this.studyDangerSoft = const Color(0xFFFFE9EC),
    this.studyWarning = const Color(0xFF965211),
    this.studyWarningSoft = const Color(0xFFFFF0CD),
    this.studyFlag = const Color(0xFFFFBE49),
    this.studyHeroLabel = const Color(0xFFDCD9FF),
    this.studyResultHero = const Color(0xFF292660),
    this.studyRing = const Color(0xFF85E5C4),
    this.studyRingTrack = const Color(0xFF524D87),
    this.studyBarrier = const Color(0x80172443),
  });

  static late AppColors current;

  SystemUiOverlayStyle get studySystemUiOverlayStyle => SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: studyBackground,
        systemNavigationBarColor: studyBackground,
        systemNavigationBarIconBrightness: Brightness.dark,
      );

  final Color primaryColor;
  final Color secondaryColor;
  final Color primaryTextColor;
  final Color secondaryTextColor;
  final Color studyBackground;
  final Color studySurface;
  final Color studyPrimary;
  final Color studyPrimaryDark;
  final Color studyPrimarySoft;
  final Color studyInk;
  final Color studyMuted;
  final Color studyBorder;
  final Color studyTrack;
  final Color studyDisabled;
  final Color studyDisabledSoft;
  final Color studyDisabledText;
  final Color studyRadio;
  final Color studySuccess;
  final Color studySuccessSoft;
  final Color studyDanger;
  final Color studyDangerSoft;
  final Color studyWarning;
  final Color studyWarningSoft;
  final Color studyFlag;
  final Color studyHeroLabel;
  final Color studyResultHero;
  final Color studyRing;
  final Color studyRingTrack;
  final Color studyBarrier;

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
    Color? studyBackground,
    Color? studySurface,
    Color? studyPrimary,
    Color? studyPrimaryDark,
    Color? studyPrimarySoft,
    Color? studyInk,
    Color? studyMuted,
    Color? studyBorder,
    Color? studyTrack,
    Color? studyDisabled,
    Color? studyDisabledSoft,
    Color? studyDisabledText,
    Color? studyRadio,
    Color? studySuccess,
    Color? studySuccessSoft,
    Color? studyDanger,
    Color? studyDangerSoft,
    Color? studyWarning,
    Color? studyWarningSoft,
    Color? studyFlag,
    Color? studyHeroLabel,
    Color? studyResultHero,
    Color? studyRing,
    Color? studyRingTrack,
    Color? studyBarrier,
  }) {
    return AppColors(
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      primaryTextColor: primaryTextColor ?? this.primaryTextColor,
      secondaryTextColor: secondaryTextColor ?? this.secondaryTextColor,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      studyBackground: studyBackground ?? this.studyBackground,
      studySurface: studySurface ?? this.studySurface,
      studyPrimary: studyPrimary ?? this.studyPrimary,
      studyPrimaryDark: studyPrimaryDark ?? this.studyPrimaryDark,
      studyPrimarySoft: studyPrimarySoft ?? this.studyPrimarySoft,
      studyInk: studyInk ?? this.studyInk,
      studyMuted: studyMuted ?? this.studyMuted,
      studyBorder: studyBorder ?? this.studyBorder,
      studyTrack: studyTrack ?? this.studyTrack,
      studyDisabled: studyDisabled ?? this.studyDisabled,
      studyDisabledSoft: studyDisabledSoft ?? this.studyDisabledSoft,
      studyDisabledText: studyDisabledText ?? this.studyDisabledText,
      studyRadio: studyRadio ?? this.studyRadio,
      studySuccess: studySuccess ?? this.studySuccess,
      studySuccessSoft: studySuccessSoft ?? this.studySuccessSoft,
      studyDanger: studyDanger ?? this.studyDanger,
      studyDangerSoft: studyDangerSoft ?? this.studyDangerSoft,
      studyWarning: studyWarning ?? this.studyWarning,
      studyWarningSoft: studyWarningSoft ?? this.studyWarningSoft,
      studyFlag: studyFlag ?? this.studyFlag,
      studyHeroLabel: studyHeroLabel ?? this.studyHeroLabel,
      studyResultHero: studyResultHero ?? this.studyResultHero,
      studyRing: studyRing ?? this.studyRing,
      studyRingTrack: studyRingTrack ?? this.studyRingTrack,
      studyBarrier: studyBarrier ?? this.studyBarrier,
    );
  }
}
