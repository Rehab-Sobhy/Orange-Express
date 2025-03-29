import 'package:Orange_Express/core/wedgits/app_line_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text(
              'الاشعارات',
              style: TextStyles.headlineLargeDark(context).copyWith(
                fontWeight: FontWeight.w500,
                color: ColorManager.mainBlack,
                fontSize: 12.sp,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Column(mainAxisSize: MainAxisSize.min, children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 20.0,
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundImage: const NetworkImage(
                                      'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500'),
                                  radius: 26.r,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('تم اضافة طلبية جديدة',
                                          style: TextStyles.titleLargeDark(
                                                  context)
                                              .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      ColorManager.mainBlack)),
                                      Text('18 مارس 2023| 10:00 صباحا',
                                          style:
                                              TextStyles.titleSmallDark(context)
                                                  .copyWith(
                                                      color: ColorManager
                                                          .subTitleColor)),
                                      Text('تم اضافة طلبية جديدة',
                                          style: TextStyles.titleSmallDark(
                                                  context)
                                              .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      ColorManager.darkGrey)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: 20.w,
                          height: 30.h,
                          decoration: BoxDecoration(
                              color: ColorManager.mainGreen,
                              borderRadius: BorderRadius.circular(5.r)),
                          child: Center(
                              child: Text(
                            'جديد',
                            style: TextStyles.titleMediumDark(context)
                                .copyWith(color: ColorManager.mainWhite),
                          )),
                        ),
                      ],
                    ),
                    AppLine(
                      width: double.infinity,
                      height: 1.h,
                    )
                  ]);
                },
                itemCount: 10),
          )
        ],
      ),
    );
  }
}
