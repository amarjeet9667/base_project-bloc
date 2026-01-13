import 'package:flutter/material.dart';

class AppFonts {
  const AppFonts._();

  static const String primaryFamily = 'Poppins';

  static const TextStyle h1 = TextStyle(
    fontFamily: primaryFamily,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle body = TextStyle(
    fontFamily: primaryFamily,
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
}

