import 'dart:io';

import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/feature/login/logic/logIn_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../notifications/logic/notify_cubit.dart';

class HomeHeaderWidget extends StatefulWidget {
  const HomeHeaderWidget({
    super.key,
  });

  @override
  State<HomeHeaderWidget> createState() => _HomeHeaderWidgetState();
}

class _HomeHeaderWidgetState extends State<HomeHeaderWidget> {
  bool isNotify = true;

  @override
  void initState() {
    super.initState();
    var notifyCubit = context.read<NotifyCubit>();
    if (notifyCubit.notificationsList.isEmpty) {
      setState(() {
        notifyCubit.getUserNotify(context).then((value) {
          notifyCubit.notificationsList
              .where((element) => isNotify = element.is_read == 0);
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<LoginCubit>();
    var notifyCubit = context.read<NotifyCubit>();
    bool isNotify = true;
    if (notifyCubit.notificationsList
        .where((element) => element.is_read == 0)
        .isEmpty) {
      isNotify = false;
    }
    return SizedBox(
      height: 80.h,
      child: Padding(
        padding: const EdgeInsets.only(
          right: 24.0,
        ),
        child: Row(
          children: [
            Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    MainClass.currUserImage,
                  ),
                  fit: BoxFit.fill,
                ),
                color: ColorManager.mainGreen,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'مرحبا بك, ${MainClass.currUserName}',
                    style: TextStyles.tableHeader(context),
                  ),
                  Text(
                    cubit.getCurrDateStr(),
                    style: TextStyles.titleMediumDark(context)
                        .copyWith(color: ColorManager.subTitleColor),
                  ),
                ],
              ),
            ),
            Spacer(),
            Stack(
              children: [
                InkWell(
                    onTap: () {
                      MainClass.currPageIndex = 5;
                      MainClass.pageController.jumpToPage(
                        MainClass.currPageIndex,
                      );
                    },
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Icon(
                        Icons.notifications,
                        color: ColorManager.mainBlack,
                        size: 18.w,
                      ),
                    )),
                (isNotify)
                    ? Positioned(
                        top: 10,
                        right: 10,
                        child: CircleAvatar(
                          radius: 14.r,
                          backgroundColor: Colors.red,
                        ),
                      )
                    : SizedBox.shrink()
              ],
            ),
            spacingHorizontal(1.w),
            InkWell(
                onTap: () {
                  MainClass.currPageIndex = 7;
                  MainClass.pageController.jumpToPage(
                    MainClass.currPageIndex,
                  );
                },
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Icon(
                    Icons.settings,
                    color: ColorManager.mainBlack,
                    size: 15.w,
                  ),
                )),
            spacingHorizontal(1.w),
            InkWell(
                onTap: () {
                  exit(0);
                },
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Icon(
                    Icons.close,
                    color: ColorManager.mainBlack,
                    size: 15.w,
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
