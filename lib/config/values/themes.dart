import 'package:dishdiscover/config/values/values.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: ColorManager.primaryColor,
    primaryColorLight: ColorManager.primaryVariant,
    scaffoldBackgroundColor: ColorManager.backgroundLight,
    iconTheme: IconThemeData(
      color: ColorManager.textColorLight,
      size: AppSize.s25,
    ),
    appBarTheme: AppBarTheme(
      color: ColorManager.backgroundLight,
      titleTextStyle: TextStyle(
          color: ColorManager.textColorLight, fontSize: FontSize.s20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: ColorManager.textColorLight),
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: ColorManager.backgroundLight,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: ColorManager.secondaryColor,
      foregroundColor: Colors.white,
    ),
    cardColor: ColorManager.surfaceLight,
    dividerColor: ColorManager.dividerLight,
    textTheme: TextTheme(
      displayLarge: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s18,
          fontWeight: FontWeightManager.bold),
      displayMedium: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s14,
          fontWeight: FontWeightManager.medium),
      displaySmall: TextStyle(
          color: ColorManager.textColorLight,
          fontSize: FontSize.s20,
          fontWeight: FontWeightManager.bold),
      bodyLarge: TextStyle(
          color: ColorManager.textColorLight,
          fontSize: FontSize.s18,
          fontWeight: FontWeightManager.bold),
      bodyMedium: TextStyle(
          color: ColorManager.textColorLight,
          fontSize: FontSize.s14,
          fontWeight: FontWeightManager.medium),
      bodySmall: TextStyle(
          color: ColorManager.textColorLight,
          fontSize: FontSize.s12,
          fontWeight: FontWeightManager.regular),
      headlineLarge: TextStyle(
          color: ColorManager.textColorLight,
          fontSize: FontSize.s28,
          fontWeight: FontWeightManager.bold),
      headlineMedium: TextStyle(
          color: ColorManager.textColorLight,
          fontSize: FontSize.s50,
          fontWeight: FontWeightManager.bold),
      headlineSmall: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s50,
          fontWeight: FontWeightManager.bold),
      labelLarge: TextStyle(
          color: ColorManager.textColorLight,
          fontSize: FontSize.s14,
          fontWeight: FontWeightManager.bold),
      labelMedium: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s14,
          fontWeight: FontWeightManager.medium),
      labelSmall: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s12,
          fontWeight: FontWeightManager.bold),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: ColorManager.primaryColor,
      textTheme: ButtonTextTheme.primary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.primaryColor,
        foregroundColor: Colors.white,
        splashFactory: NoSplash.splashFactory,
        elevation: AppSize.s6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: ColorManager.primaryColor,
    scaffoldBackgroundColor: ColorManager.backgroundDark,
    iconTheme: IconThemeData(
      color: ColorManager.textColorDark,
      size: AppSize.s25,
    ),
    appBarTheme: AppBarTheme(
      color: ColorManager.backgroundDark,
      titleTextStyle: TextStyle(
          color: ColorManager.textColorDark, fontSize: FontSize.s20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: ColorManager.textColorDark),
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: ColorManager.backgroundDark,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: ColorManager.secondaryDark,
      foregroundColor: Colors.black,
    ),
    cardColor: ColorManager.surfaceDark,
    dividerColor: ColorManager.dividerDark,
    textTheme: TextTheme(
      displayLarge: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s18,
          fontWeight: FontWeightManager.bold),
      displayMedium: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s14,
          fontWeight: FontWeightManager.medium),
      displaySmall: TextStyle(
          color: ColorManager.textColorDark,
          fontSize: FontSize.s20,
          fontWeight: FontWeightManager.bold),
      bodyLarge: TextStyle(
          color: ColorManager.textColorDark,
          fontSize: FontSize.s18,
          fontWeight: FontWeightManager.bold),
      bodyMedium: TextStyle(
          color: ColorManager.textColorDark,
          fontSize: FontSize.s14,
          fontWeight: FontWeightManager.medium),
      bodySmall: TextStyle(
          color: ColorManager.textColorDark,
          fontSize: FontSize.s12,
          fontWeight: FontWeightManager.regular),
      headlineLarge: TextStyle(
          color: ColorManager.textColorDark,
          fontSize: FontSize.s28,
          fontWeight: FontWeightManager.bold),
      headlineMedium: TextStyle(
          color: ColorManager.textColorDark,
          fontSize: FontSize.s50,
          fontWeight: FontWeightManager.bold),
      headlineSmall: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s50,
          fontWeight: FontWeightManager.bold),
      labelLarge: TextStyle(
          color: ColorManager.textColorDark,
          fontSize: FontSize.s18,
          fontWeight: FontWeightManager.bold),
      labelMedium: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s14,
          fontWeight: FontWeightManager.medium),
      labelSmall: TextStyle(
          color: ColorManager.primaryVariant,
          fontSize: FontSize.s12,
          fontWeight: FontWeightManager.bold),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: ColorManager.primaryColor,
      textTheme: ButtonTextTheme.primary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.primaryColor,
        foregroundColor: Colors.black,
        splashFactory: NoSplash.splashFactory,
        elevation: AppSize.s6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
  );
}
