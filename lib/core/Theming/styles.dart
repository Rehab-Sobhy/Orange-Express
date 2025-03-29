import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextStyles {
  static TextStyle displayLargeDark(BuildContext context) =>
      Theme.of(context).textTheme.displayLarge!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);
  static TextStyle displayLargeLight(BuildContext context) =>
      Theme.of(context).textTheme.displayLarge!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
  static TextStyle displayMediumDark(BuildContext context) =>
      Theme.of(context).textTheme.displayMedium!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);
  static TextStyle displayMediumLight(BuildContext context) =>
      Theme.of(context).textTheme.displayMedium!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
  static TextStyle displaySmallDark(BuildContext context) =>
      Theme.of(context).textTheme.displaySmall!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);
  static TextStyle displaySmallLight(BuildContext context) =>
      Theme.of(context).textTheme.displaySmall!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
/*************  ✨ Codeium Command ⭐  *************/
  /// ****  6a5b390d-3fe0-4ac9-a1df-8dd29fb39411  ******
  static TextStyle headlineLargeLight(BuildContext context) =>
      Theme.of(context).textTheme.headlineLarge!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);

  static TextStyle headlineMediumLight(BuildContext context) =>
      Theme.of(context).textTheme.headlineMedium!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);

  static TextStyle headlineSmallLight(BuildContext context) =>
      Theme.of(context).textTheme.headlineSmall!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);

  static TextStyle headlineLargeDark(BuildContext context) =>
      Theme.of(context).textTheme.headlineLarge!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle headlineMediumDark(BuildContext context) =>
      Theme.of(context).textTheme.headlineMedium!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle headlineSmallDark(BuildContext context) =>
      Theme.of(context).textTheme.headlineSmall!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle titleLargeLight(BuildContext context) =>
      Theme.of(context).textTheme.titleLarge!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);

  static TextStyle titleLargeDark(BuildContext context) =>
      Theme.of(context).textTheme.titleLarge!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);
  static TextStyle titleMediumLight(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);

  static TextStyle titleMediumDark(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);
  static TextStyle titleSmallLight(BuildContext context) =>
      Theme.of(context).textTheme.titleSmall!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
  static TextStyle titleSmallDark(BuildContext context) =>
      Theme.of(context).textTheme.titleSmall!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle bodyLargeLight(BuildContext context) =>
      Theme.of(context).textTheme.bodyLarge!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);

  static TextStyle bodyLargeDark(BuildContext context) =>
      Theme.of(context).textTheme.bodyLarge!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle bodyMediumLight(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
  static TextStyle bodyMediumDark(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle bodySmallLight(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);

  static TextStyle bodySmallDark(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);
  static TextStyle labelLargeLight(BuildContext context) =>
      Theme.of(context).textTheme.labelLarge!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
  static TextStyle labelLargeDark(BuildContext context) =>
      Theme.of(context).textTheme.labelLarge!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle labelMediumLight(BuildContext context) =>
      Theme.of(context).textTheme.labelMedium!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
  static TextStyle labelMediumDark(BuildContext context) =>
      Theme.of(context).textTheme.labelMedium!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

  static TextStyle labelSmallLight(BuildContext context) =>
      Theme.of(context).textTheme.labelSmall!.copyWith(
          color: ColorManager.mainWhite, fontFamily: MainClass.fontFamily);
  static TextStyle labelSmallDark(BuildContext context) =>
      Theme.of(context).textTheme.labelSmall!.copyWith(
          color: ColorManager.mainGreen, fontFamily: MainClass.fontFamily);

/*************  ✨ Codeium Command ⭐  *************/
  /// A style for table headers.
  ///
  /// It is based on [titleLargeDark] with the following modifications:
  ///
  /// - [fontWeight] is set to [FontWeight.w500].
  /// - [color] is set to [ColorManager.mainBlack].
  /// - [fontSize] is set to 5.sp.
  ///
  /// This style is used for table headers in the application.
  /// ****  3108ff83-91b7-40eb-ab2b-37430cb0121c  ******
  static TextStyle tableHeader(BuildContext context) =>
      titleLargeDark(context).copyWith(
        fontWeight: FontWeight.w500,
        color: ColorManager.mainBlack,
        fontSize: 5.sp,
      );
}
