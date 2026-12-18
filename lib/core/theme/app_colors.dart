import 'package:flutter/material.dart';

class AppColors {
  final Color scaffoldBackground;
  final Color appBar;
  final Color card1;
  final Color card2;
  final Color selectedCard;
  final Color button;
  final Color text1;
  final Color text2;
  final Color sliderTrack;
  final Color success;
  final Color warning;
  final Color danger;

  AppColors({
    required this.scaffoldBackground,
    required this.appBar,
    required this.card1,
    required this.card2,
    required this.selectedCard,
    required this.button,
    required this.text1,
    required this.text2,
    required this.sliderTrack,
    required this.success,
    required this.warning,
    required this.danger,
  });

  static AppColors light = AppColors(
    scaffoldBackground: Color(0xffF8F9FA),

    appBar: Color(0xffFFFFFF),
    card1: Color(0xffFFFFFF),

    card2: Color(0xffFFFFFF),
    selectedCard: Color(0xffE9ECEF),

    button: Color(0xff3D81E8),

    text1: Color(0xff2D3436),

    text2: Color(0xff6C757D),

    sliderTrack: Color(0xff3D81E8),

    success: Color(0xff21BF73),
    warning: Color(0xffF2A33C),
    danger: Color(0xffE5484D),
  );

  static final AppColors dark = AppColors(
    scaffoldBackground: Color(0xff1C2135),

    appBar: Color(0xff24263B),

    card1: Color(0xff24263B),
    card2: Color(0xFF333244),
    selectedCard: Colors.transparent,

    button: Color(0xff3D81E8),

    text1: Color(0xffFFFFFF),

    text2: Color(0xff8B8C9E),

    sliderTrack: Color(0xff3D81E8),
    success: Color(0xff21BF73),
    warning: Color(0xffF2A33C),
    danger: Color(0xffE5484D),
  );
}
