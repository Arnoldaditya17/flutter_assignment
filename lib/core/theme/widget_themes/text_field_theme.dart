import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class D4MTextFormFieldTheme {
  D4MTextFormFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: D4MColors.darkGrey,
    suffixIconColor: D4MColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: TSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(fontSize: D4MSizes.fontSizeMd, color: D4MColors.black),
    hintStyle: const TextStyle().copyWith(fontSize: D4MSizes.fontSizeSm, color: D4MColors.black),
    errorStyle: const TextStyle().copyWith(fontStyle: FontStyle.normal),
    floatingLabelStyle: const TextStyle().copyWith(color: D4MColors.black.withOpacity(0.8)),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.grey),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.grey),
    ),
    focusedBorder:const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.dark),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.warning),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: D4MColors.warning),
    ),
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: D4MColors.darkGrey,
    suffixIconColor: D4MColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: TSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(fontSize: D4MSizes.fontSizeMd, color: D4MColors.white),
    hintStyle: const TextStyle().copyWith(fontSize: D4MSizes.fontSizeSm, color: D4MColors.white),
    floatingLabelStyle: const TextStyle().copyWith(color: D4MColors.white.withOpacity(0.8)),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.darkGrey),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.darkGrey),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.white),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: D4MColors.warning),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(D4MSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: D4MColors.warning),
    ),
  );
}
