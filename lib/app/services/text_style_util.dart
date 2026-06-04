import 'package:flutter/material.dart';

class TextStyleUtil {
  static TextStyle regular({
    required double fontSize,
    Color color = Colors.white,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w400,
      fontSize: fontSize,
      color: color,
      height: height,
    );
  }

  static TextStyle medium({
    required double fontSize,
    Color color = Colors.white,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w500,
      fontSize: fontSize,
      color: color,
      height: height,
    );
  }

  static TextStyle semiBold({
    required double fontSize,
    Color color = Colors.white,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w600,
      fontSize: fontSize,
      color: color,
      height: height,
    );
  }

  static TextStyle bold({
    required double fontSize,
    Color color = Colors.white,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700,
      fontSize: fontSize,
      color: color,
      height: height,
    );
  }
}
