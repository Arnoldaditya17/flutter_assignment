

import 'package:assignment_project/core/theme/widget_themes/appbar_theme.dart';
import 'package:assignment_project/core/theme/widget_themes/bottom_sheet_theme.dart';
import 'package:assignment_project/core/theme/widget_themes/checkbox_theme.dart';
import 'package:assignment_project/core/theme/widget_themes/chip_theme.dart';
import 'package:assignment_project/core/theme/widget_themes/elevated_button_theme.dart';
import 'package:assignment_project/core/theme/widget_themes/outlined_button_theme.dart';
import 'package:assignment_project/core/theme/widget_themes/text_field_theme.dart';
import 'package:assignment_project/core/theme/widget_themes/text_theme.dart';
import 'package:flutter/material.dart';



import '../constants/colors.dart';

class D4MAppTheme {
  D4MAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    disabledColor: D4MColors.grey,
    brightness: Brightness.light,
    primaryColor: D4MColors.primary,
    textTheme: D4MTextTheme.lightTextTheme,
    chipTheme: D4MChipTheme.lightChipTheme,
    scaffoldBackgroundColor: D4MColors.white,
    appBarTheme: D4MAppBarTheme.lightAppBarTheme,
    checkboxTheme: D4MCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: D4MElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: D4MOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: D4MTextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    disabledColor: D4MColors.grey,
    brightness: Brightness.dark,
    primaryColor: D4MColors.primary,
    textTheme: D4MTextTheme.darkTextTheme,
    chipTheme: D4MChipTheme.darkChipTheme,
    scaffoldBackgroundColor: D4MColors.black,
    appBarTheme: D4MAppBarTheme.darkAppBarTheme,
    checkboxTheme: D4MCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: D4MElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: D4MOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: D4MTextFormFieldTheme.darkInputDecorationTheme,
  );
}
