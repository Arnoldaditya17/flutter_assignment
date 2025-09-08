import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class D4MChipTheme {
  D4MChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: D4MColors.grey.withOpacity(0.4),
    labelStyle: const TextStyle(color: D4MColors.black),
    selectedColor: D4MColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: D4MColors.white,
  );

  static ChipThemeData darkChipTheme = const ChipThemeData(
    disabledColor: D4MColors.darkerGrey,
    labelStyle: TextStyle(color: D4MColors.white),
    selectedColor: D4MColors.primary,
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: D4MColors.white,
  );
}
