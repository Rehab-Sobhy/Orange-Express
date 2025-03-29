import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/helpers/main_class.dart';

class DriverFooterWidget extends StatelessWidget {
  const DriverFooterWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50.h,
      child: Row(children: [
        Expanded(
          child: Text('عرض 1 إلى 9 من 50 مدخلاً',
              style: TextStyles.titleLargeDark(context)
                  .copyWith(color: ColorManager.subTitleColor)),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.end, children: <Widget>[
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CircleAvatar(
                  backgroundColor: ColorManager.lightGrey,
                  radius: 16.r,
                  child: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: InkWell(
                        onTap: () {
                          MainClass.showMessageSnack(context, 'لا يوجد',
                              Colors.red, ColorManager.mainWhite);
                        },
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: ColorManager.subTitleColor,
                          size: 18,
                        ),
                      )))),
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  8,
                  (index) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: CircleAvatar(
                          backgroundColor: (MainClass.driverPageIndex == index)
                              ? ColorManager.mainGreen
                              : ColorManager.mainWhite,
                          radius: 16.r,
                          child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text((index + 1).toString(),
                                  style: TextStyles.titleMediumDark(context)
                                      .copyWith(
                                          color: (MainClass.driverPageIndex ==
                                                  index)
                                              ? ColorManager.mainWhite
                                              : ColorManager.mainBlack,
                                          fontWeight: FontWeight.w500))),
                        ),
                      ))),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CircleAvatar(
                  backgroundColor: ColorManager.lightGrey,
                  radius: 16.r,
                  child: InkWell(
                    onTap: () {
                      MainClass.showMessageSnack(
                        context,
                        'لا يوجد',
                        Colors.red,
                        ColorManager.mainWhite,
                      );
                    },
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: ColorManager.subTitleColor,
                      size: 18,
                    ),
                  ))),
        ]),
      ]),
    );
  }
}
