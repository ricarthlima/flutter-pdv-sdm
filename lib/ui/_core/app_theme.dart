import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  ThemeData theme = ThemeData().copyWith(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.main,
      brightness: Brightness.light,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.mainLight,
      toolbarHeight: 64,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.vertical(bottom: Radius.circular(8)),
      ),
      shadowColor: AppColors.textDark,
    ),
    primaryTextTheme: ThemeData().primaryTextTheme.apply(
          fontFamily: 'Pogonia',
          bodyColor: AppColors.textDark,
        ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        fontFamily: 'Quache',
      ),
      titleMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        fontFamily: 'Quache',
      ),
      titleSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        fontFamily: 'Quache',
      ),
      bodyLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
      bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
    ).apply(fontFamily: 'Pogonia', bodyColor: AppColors.textDark),
    inputDecorationTheme: InputDecorationThemeData(
      labelStyle: TextStyle(color: AppColors.textDark),
      border: OutlineInputBorder(),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.main,
      foregroundColor: Colors.white,
    ),
    listTileTheme: ListTileThemeData(
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return Colors.grey;
          }
          return AppColors.main;
        }),
        foregroundColor: WidgetStatePropertyAll(Colors.white),
      ),
    ),
  );
}
