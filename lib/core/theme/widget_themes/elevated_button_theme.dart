import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/sizes.dart';

/* -- Light & Dark Elevated Button Themes -- */
class D4MElevatedButtonTheme {
  D4MElevatedButtonTheme._(); //To avoid creating instances


  /* -- Light Theme -- */
  static final lightElevatedButtonTheme  = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: D4MColors.light,
      backgroundColor: D4MColors.primary,
      disabledForegroundColor: D4MColors.darkGrey,
      disabledBackgroundColor: D4MColors.buttonDisabled,
      side: const BorderSide(color: D4MColors.primary),
      padding: const EdgeInsets.symmetric(vertical: D4MSizes.buttonHeight),
      textStyle: const TextStyle(fontSize: 16, color: D4MColors.textWhite, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(D4MSizes.buttonRadius)),
    ),
  );

  /* -- Dark Theme -- */
  static final darkElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: D4MColors.light,
      backgroundColor: D4MColors.primary,
      disabledForegroundColor: D4MColors.darkGrey,
      disabledBackgroundColor: D4MColors.darkerGrey,
      side: const BorderSide(color: D4MColors.primary),
      padding: const EdgeInsets.symmetric(vertical: D4MSizes.buttonHeight),
      textStyle: const TextStyle(fontSize: 16, color: D4MColors.textWhite, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(D4MSizes.buttonRadius)),
    ),
  );
}
