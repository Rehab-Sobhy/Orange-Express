import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24.0,
        ),
        child: Row(
          children: [
            Container(
              width: 17.w,
              height: 50.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
                  ),
                  fit: BoxFit.fill,
                ),
                color: ColorManager.mainGreen,
                borderRadius: BorderRadius.circular(50.r),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'John Doe',
                    style: TextStyles.tableHeader(context),
                  ),
                  Text(
                    '8:32 صباحا -12 مارس 2023',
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
                    child: SizedBox(
                      width: 15.w,
                      height: 42.h,
                      child: Icon(
                        Icons.notifications,
                        color: ColorManager.mainBlack,
                        size: 15.w,
                      ),
                    )),
                Positioned(
                  top: 0,
                  right: 10,
                  child: Container(
                    width: 15.w,
                    height: 15.h,
                    decoration: const BoxDecoration(
                        color: Colors.red, shape: BoxShape.circle),
                  ),
                )
              ],
            ),
            // InkWell(
            //     onTap: () {
            //       exit(0);
            //     },
            //     child: Icon(
            //       Icons.close,
            //       color: ColorManager.mainBlack,
            //       size: 10.w,
            //     ))
          ],
        ),
      ),
    );
  }
}
