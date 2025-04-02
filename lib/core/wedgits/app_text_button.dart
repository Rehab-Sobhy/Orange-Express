import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Theming/colors.dart';
import '../Theming/styles.dart';

class AppTextButton extends StatelessWidget {
  final double? borderRadius;
  final Color? backgroundColor;
  final double? buttWidth;
  final double? buttHeight;
  final Widget? buttonText;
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
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: buttWidth ?? MediaQuery.of(context).size.width * 0.08.w,
      height: buttHeight ?? MediaQuery.of(context).size.height * 0.05.h,
      child: TextButton.icon(
        icon: icon ?? const SizedBox(),
        label: Padding(
          padding: const EdgeInsets.all(8.0),
          child: buttonText ?? SizedBox(),
        ),
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(5.0),
          side: WidgetStateProperty.all(BorderSide(
              color: borderColor ?? ColorManager.mainGreen,
              width: borderWidth ?? 1.0)),
          minimumSize: WidgetStateProperty.all(
              Size(buttWidth ?? double.infinity.w, buttHeight ?? 25.h)),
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
