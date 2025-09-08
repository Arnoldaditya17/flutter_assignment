import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';

/* -- Light & Dark Outlined Button Themes -- */
class D4MOutlinedButtonTheme {
  D4MOutlinedButtonTheme._(); //To avoid creating instances


  /* -- Light Theme -- */
  static final lightOutlinedButtonTheme  = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: D4MColors.dark,
      side: const BorderSide(color: D4MColors.borderPrimary),
      textStyle: const TextStyle(fontSize: 16, color: D4MColors.black, fontWeight: FontWeight.w600),
      padding: const EdgeInsets.symmetric(vertical: D4MSizes.buttonHeight, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(D4MSizes.buttonRadius)),
    ),
  );

  /* -- Dark Theme -- */
  static final darkOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: D4MColors.light,
      side: const BorderSide(color: D4MColors.borderPrimary),
      textStyle: const TextStyle(fontSize: 16, color: D4MColors.textWhite, fontWeight: FontWeight.w600),
      padding: const EdgeInsets.symmetric(vertical: D4MSizes.buttonHeight, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(D4MSizes.buttonRadius)),
    ),
  );
}
