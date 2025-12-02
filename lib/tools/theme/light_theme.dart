
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

ThemeData light = ThemeData(
  fontFamily: 'Roboto',
  scaffoldBackgroundColor: Colors.white,
  primaryColorDark: Color(0xFF093734),// app bar background color
  primaryColor: Color(0xFF42BA77),
  primaryColorLight: Color(0xFF42BA77).withOpacity(0.2),
  secondaryHeaderColor: Color(0xFF093734).withOpacity(0.8), // button color and devider
  focusColor: Colors.black, // text color
  indicatorColor: Color(0xFF093734),
  highlightColor: Colors.white,// common color white
  shadowColor: Colors.white,
);
class AppColors {// Light teal
  static const Color redColor = Colors.red;
  static const Color greyColor = Colors.grey;
  static const Color primary = Color(0xFF42BA77); // Green color
  static const Color secondary = Color(0xFF093734); // dark green
  static const Color white = Color(0xFFFFFFFF); // white color

  static const Color black = Colors.black; // black
}