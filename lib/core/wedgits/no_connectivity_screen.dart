import 'package:Orange_Express/core/Routing/routes.dart';
import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/extensions.dart';
import 'package:Orange_Express/core/helpers/network_controller.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../Theming/styles.dart';

class NoConnectivityScreen extends StatelessWidget {
  const NoConnectivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
          child: Scaffold(
        body: Center(
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: SvgPicture.asset('assets/svgs/noconnection.svg',
                    width: MediaQuery.of(context).size.width * 0.7.w,
                    height: MediaQuery.of(context).size.height * 0.45.h),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('لا يوجد اتصال بالانترنت',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 25.sp,
                            fontWeight: FontWeight.bold)),
                    Text('يرجى التحقق من اتصالك وإعادة المحاولة',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: ColorManager.subTitleColor,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                        )),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: AppTextButton(
                          borderRadius: 10.0,
                          buttonText: Text('اعادة المحاولة',
                              style: TextStyles.headlineLargeLight(context)),
                          onPressed: () {
                            NetworkController.checkNetwork().then((value) {
                              if (value) {
                                context
                                    .pushReplacementNamed(Routes.loginScreen);
                              }
                            });
                          }),
                    )
                  ],
                ),
              ),
            ),
          ]),
        ),
      )),
    );
  }
}
