import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Theming/colors.dart';
import '../Theming/styles.dart';

class AppTextButton extends StatelessWidget {
  final double? borderRadius;
  final Color? backgroundColor;
  final double? buttWidth;
  final double? buttHeight;
  final String buttonText;
  final TextStyle? textStyle;
  final Color? borderColor;
  final double? borderWidth;
  final VoidCallback? onPressed;

  final Widget? icon;
  const AppTextButton(
      {super.key,
      this.borderRadius,
      this.backgroundColor,
      this.buttWidth,
      this.buttHeight,
      this.borderColor,
      this.borderWidth,
      this.icon,
      required this.buttonText,
      required this.textStyle,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: buttWidth ?? 25.w,
      height: buttHeight ?? 25.h,
      child: TextButton.icon(
        icon: icon ?? const SizedBox(),
        label: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(buttonText,
              style: textStyle ?? TextStyles.headlineLargeLight(context)),
        ),
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(5.0),
          side: WidgetStateProperty.all(BorderSide(
              color: borderColor ?? ColorManager.mainGreen,
              width: borderWidth ?? 1.0)),
          minimumSize: WidgetStateProperty.all(
              Size(buttWidth ?? double.infinity.w, buttHeight ?? 25.h)),
          textStyle: WidgetStateProperty.all(
              textStyle ?? TextStyles.headlineLargeLight(context)),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 16.0),
            ),
          ),
          backgroundColor: WidgetStateProperty.all(
              backgroundColor ?? ColorManager.mainGreen),
        ),
        onPressed: () {
          onPressed!();
        },
        // child: FittedBox(
        //   child: Padding(
        //     padding: const EdgeInsets.all(8.0),
        //     child: Text(
        //       buttonText,
        //       style: textStyle ?? TextStyles.headlineLargeDark(context),
        //     ),
        //   ),
        // ),
      ),
    );
  }
}
