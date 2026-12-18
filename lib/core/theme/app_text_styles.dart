import 'package:flutter/material.dart';

class AppTextStyles {
  // "BMI Calculator" in the top bar.
  static TextStyle title(Color color) {
    return TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: color);
  }

  // "Height", "Weight", "Age".
  static TextStyle cardLabel(Color color) {
    return TextStyle(fontSize: 20, fontWeight: FontWeight.w300, color: color);
  }

  // "Male", "Female".
  static TextStyle optionLabel(Color color) {
    return TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: color);
  }

  // The big numbers: 150, 60, 26.
  static TextStyle value(Color color) {
    return TextStyle(fontSize: 40, fontWeight: FontWeight.w700, color: color);
  }

  // The small "cm" after the height.
  static TextStyle valueUnit(Color color) {
    return TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: color);
  }

  // The "-" and "+" inside the round buttons.
  static TextStyle stepGlyph(Color color) {
    return TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      color: color,
      height: 1,
    );
  }

  // "Calculate" and "Re Calculate".
  static TextStyle buttonLabel(Color color) {
    return TextStyle(fontSize: 32, fontWeight: FontWeight.w600, color: color);
  }

  // "Your Result" on the result screen.
  static TextStyle resultHeading(Color color) {
    return TextStyle(fontSize: 40, fontWeight: FontWeight.w700, color: color);
  }

  // The big number on the result card.
  static TextStyle resultValue(Color color) {
    return TextStyle(fontSize: 64, fontWeight: FontWeight.w700, color: color);
  }

  // "Normal", "Overweight", "Underweight", "Obese".
  static TextStyle resultCategory(Color color) {
    return TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color);
  }

  // The sentence under the number.
  static TextStyle resultMessage(Color color) {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: color,
      height: 1.4,
    );
  }
}
