import 'package:flutter/material.dart';

class AppColors {
  final Color scaffoldBackground;
  final Color appBar;
  final Color card1;
  final Color card2;
  final Color selectedCard;
  final Color iconSelected;
  final Color iconUnSelected;
  final Color border;
  final Color icon;
  final Color buttonText;
  final Color text1;
  final Color text2;
  final Color sliderTrack;
  final Color normal;
  final Color underweight;
  final Color overweight;
  final Color obese;

  AppColors({
    required this.scaffoldBackground,
    required this.appBar,
    required this.card1,
    required this.card2,
    required this.selectedCard,
    required this.iconSelected,
    required this.iconUnSelected,
    required this.border,
    required this.icon,
    required this.buttonText,

    required this.text1,
    required this.text2,
    required this.sliderTrack,
    required this.normal,
    required this.underweight,
    required this.obese,
    required this.overweight,
  });

  static AppColors light = AppColors(
    scaffoldBackground: Color(0xffF8F9FA),

    appBar: Color(0xffFFFFFF),
    card1: Color(0xffFFFFFF),

    icon: Color(0xff2D3436),
    iconSelected: Color(0xff3D81E8),
    iconUnSelected: Color(0xff6C757D),
    border: Color(0xff3D81E8),
    card2: Color(0xffFFFFFF),
    selectedCard: Color(0xffFFFFFF),

    buttonText: Color(0xffFFFFFF),
    text1: Color(0xff2D3436),

    text2: Color(0xff6C757D),

    sliderTrack: Color(0xff3D81E8),

    normal: Color(0xff21BF73),
    underweight: Color(0xffF2A33C),
    obese: Color(0xffE5484D),
    overweight: Color(0xffC06C84),
  );

  static final AppColors dark = AppColors(
    scaffoldBackground: Color(0xff1C2135),

    appBar: Color(0xff24263B),

    card1: Color(0xff24263B),
    card2: Color(0xFF333244),
    selectedCard: Color(0xff24263B),

    iconSelected: Color(0xffFFFFFF),
    iconUnSelected: Color(0xffFFFFFF),
    border: Colors.transparent,
    icon: Color(0xffFFFFFF),
    buttonText: Color(0xff8B8C9E),

    text1: Color(0xffFFFFFF),

    text2: Color(0xff8B8C9E),

    sliderTrack: Color(0xff3D81E8),
    normal: Color(0xff21BF73),
    underweight: Color(0xffF2A33C),
    obese: Color(0xffE5484D),
    overweight: Color(0xffC06C84),
  );
}
