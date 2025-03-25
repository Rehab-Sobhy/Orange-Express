import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

SizedBox spacingHorizontal(double width) => SizedBox(width: width.w);
SizedBox spacingVertical(double height) => SizedBox(height: height.h);
double deviceWidth(BuildContext context) => ScreenUtil().screenWidth;
double deviceHeight(BuildContext context) => ScreenUtil().screenHeight;
