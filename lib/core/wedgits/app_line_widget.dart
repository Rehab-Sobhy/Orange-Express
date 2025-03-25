import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppLine extends StatelessWidget {
  final double? height;

  final double? width;
  const AppLine({super.key, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width / 3,
      child: Divider(
        thickness: 0.75.sp,
        height: height ?? 40.h,
        color: ColorManager.lightGrey,
      ),
    );
  }
}
