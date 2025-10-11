import 'package:flutter/material.dart';
import 'package:thimar_ccic_2025_g1/core/logic/cache_helper.dart';

class AppTheme {
  static bool isDark = CacheHelper.isDark;

  static ThemeMode get currentMode => isDark ? ThemeMode.dark : ThemeMode.light;

  static const primaryLight = Color(0xff4C8613);
  static const primaryDark = Color(0xff16c381);

  static ThemeData get light => ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
        shadowColor: Colors.black,
        cardColor: Colors.grey[100],
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                fixedSize: Size.fromHeight(60),
                disabledBackgroundColor: primaryDark.withValues(alpha: .2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)))),
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryDark,
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: primaryDark,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        )),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
        ),
        useMaterial3: true,
        fontFamily: "Tajawal",
      );

  static ThemeData get dark => ThemeData(
      primaryColor: primaryDark,
      cardColor: Colors.grey[600],
      shadowColor: Colors.white,
      appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
      floatingActionButtonTheme: FloatingActionButtonThemeData(elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(),
          hintStyle: TextStyle(color: Colors.white),
          labelStyle: TextStyle(color: Colors.white)),
      filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
              textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              fixedSize: Size.fromHeight(60),
              backgroundColor: primaryDark,
              disabledForegroundColor: Colors.white.withValues(alpha: .5),
              disabledBackgroundColor: primaryDark.withValues(alpha: .2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)))),
      scaffoldBackgroundColor: Color(0xff1b1b1b),
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryDark,
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: primaryDark,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      )),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
      ),
      useMaterial3: true,
      fontFamily: "Tajawal",
      textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white), bodyLarge: TextStyle(color: Colors.white)));
}
